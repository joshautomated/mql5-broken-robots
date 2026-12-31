// Moving average cross on closed candles. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/moving-average-cross
input int Fast = 20;
input int Slow = 50;
int f = INVALID_HANDLE, s = INVALID_HANDLE;

int OnInit()
  {
   f = iMA(_Symbol, _Period, Fast, 0, MODE_EMA, PRICE_CLOSE);
   s = iMA(_Symbol, _Period, Slow, 0, MODE_EMA, PRICE_CLOSE);
   return(f == INVALID_HANDLE || s == INVALID_HANDLE ? INIT_FAILED : INIT_SUCCEEDED);
  }

int Cross()              // 1 up, -1 down, 0 none
  {
   double a[], b[];
   if(CopyBuffer(f, 0, 1, 2, a) != 2 || CopyBuffer(s, 0, 1, 2, b) != 2)
      return(0);
   if(a[0] <= b[0] && a[1] > b[1])      // [0] is the older of the two
      return(1);
   if(a[0] >= b[0] && a[1] < b[1])
      return(-1);
   return(0);
  }

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, _Period, 0) == last)
      return;
   last = iTime(_Symbol, _Period, 0);

   int c = Cross();
   if(c != 0)
      PrintFormat("EMA %d crossed %s EMA %d at %.2f", Fast, c > 0 ? "above" : "below", Slow, iClose(_Symbol, _Period, 1));
  }
