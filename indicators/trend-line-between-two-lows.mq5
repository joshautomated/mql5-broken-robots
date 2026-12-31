// Draw a trend line by code. The usual mistake, and more: https://joshautomated.com/mql5-code/trend-line-between-two-lows
#property indicator_chart_window
#property indicator_plots 0
input int Side = 6;                                                 // candles on both sides that must be higher
const string MINE = "trend_";

int OnCalculate(const int total, const int done, const datetime &time[], const double &open[], const double &high[], const double &low[],
                const double &close[], const long &tick_volume[], const long &volume[], const int &spread[])
  {
   if(total == done || total < 300)
      return(total);                                                // once a candle is enough
   int found[2], n = 0;
   for(int i = total - 2 - Side; i > total - 300 && n < 2; i--)
     {
      bool lowest = true;
      for(int k = 1; k <= Side && lowest; k++)
         lowest = low[i] < low[i - k] && low[i] <= low[i + k];
      if(lowest && (n == 0 || low[i] < low[found[0]]))
         found[n++] = i;                                            // the newest low, and an older one below it
     }
   ObjectsDeleteAll(0, MINE);
   if(n < 2)
      return(total);
   ObjectCreate(0, MINE + "line", OBJ_TREND, 0, time[found[1]], low[found[1]], time[found[0]], low[found[0]]);
   ObjectSetInteger(0, MINE + "line", OBJPROP_RAY_RIGHT, true);
   ObjectSetInteger(0, MINE + "line", OBJPROP_COLOR, clrGold);
   ObjectSetInteger(0, MINE + "line", OBJPROP_WIDTH, 3);
   return(total);
  }

void OnDeinit(const int reason)
  {
   ObjectsDeleteAll(0, MINE);
   ChartRedraw();
  }
