// Is the price above the Ichimoku cloud. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/ichimoku-cloud
int ichi = INVALID_HANDLE;

int OnInit()
  {
   ichi = iIchimoku(_Symbol, _Period, 9, 26, 52);
   return(ichi == INVALID_HANDLE ? INIT_FAILED : INIT_SUCCEEDED);
  }

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, PERIOD_H4, 0) == last)
      return;
   last = iTime(_Symbol, PERIOD_H4, 0);

   double a[], b[];
   if(CopyBuffer(ichi, 2, 1, 1, a) != 1 || CopyBuffer(ichi, 3, 1, 1, b) != 1)
      return;
   double top = MathMax(a[0], b[0]), bottom = MathMin(a[0], b[0]), price = iClose(_Symbol, _Period, 1);
   PrintFormat("Price %.2f, cloud from %.2f to %.2f: %s", price, bottom, top, price > top ? "above" : price < bottom ? "below" : "inside");
  }
