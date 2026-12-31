// Color single candles by a rule. The usual mistake, and more: https://joshautomated.com/mql5-code/color-candles-by-a-rule
#property indicator_chart_window
#property indicator_buffers 5
#property indicator_plots   1
#property indicator_type1   DRAW_COLOR_CANDLES
#property indicator_color1  clrGold, clrOrchid
input int    Candles = 20;
input double Times   = 1.8;                                         // how much larger than usual
double O[], H[], L[], C[], Color[];

int OnInit()
  {
   SetIndexBuffer(0, O, INDICATOR_DATA);
   SetIndexBuffer(1, H, INDICATOR_DATA);
   SetIndexBuffer(2, L, INDICATOR_DATA);
   SetIndexBuffer(3, C, INDICATOR_DATA);
   SetIndexBuffer(4, Color, INDICATOR_COLOR_INDEX);
   return(INIT_SUCCEEDED);
  }

int OnCalculate(const int total, const int done, const datetime &time[], const double &open[], const double &high[], const double &low[],
                const double &close[], const long &tick_volume[], const long &volume[], const int &spread[])
  {
   for(int i = MathMax(0, done - 1); i < total; i++)
     {
      O[i] = H[i] = L[i] = C[i] = EMPTY_VALUE;
      if(i < Candles)
         continue;
      double sum = 0;
      for(int k = 1; k <= Candles; k++)
         sum += high[i - k] - low[i - k];
      if(high[i] - low[i] < Times * sum / Candles)
         continue;                                                  // a usual candle: leave it alone
      O[i] = open[i];
      H[i] = high[i];
      L[i] = low[i];
      C[i] = close[i];
      Color[i] = close[i] >= open[i] ? 0 : 1;
     }
   return(total);
  }
