// Moving average of a higher timeframe. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/higher-timeframe-moving-average
input ENUM_TIMEFRAMES Higher = PERIOD_H4;
input int Length = 50;
int ma = INVALID_HANDLE;

int OnInit()
  {
   ma = iMA(_Symbol, Higher, Length, 0, MODE_EMA, PRICE_CLOSE);
   return(ma == INVALID_HANDLE ? INIT_FAILED : INIT_SUCCEEDED);
  }

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, Higher, 0) == last)
      return;                                    // once for every candle of the higher timeframe
   last = iTime(_Symbol, Higher, 0);

   double v[];
   if(CopyBuffer(ma, 0, 1, 1, v) != 1)
      return;
   double price = iClose(_Symbol, Higher, 1);
   PrintFormat("%s closed at %.2f, %s its average of %.2f", EnumToString(Higher), price, price > v[0] ? "above" : "below", v[0]);
  }
