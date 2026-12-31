// Show a higher timeframe on a lower chart. The usual mistake, and more: https://joshautomated.com/mql5-code/higher-timeframe-line-on-the-chart
#property indicator_chart_window
#property indicator_buffers 1
#property indicator_plots   1
#property indicator_type1   DRAW_LINE
#property indicator_color1  clrGold
#property indicator_width1  3
input ENUM_TIMEFRAMES Higher  = PERIOD_H4;
input int             Candles = 20;
double Line[];
int    average = INVALID_HANDLE;

int OnInit()
  {
   SetIndexBuffer(0, Line, INDICATOR_DATA);
   average = iMA(_Symbol, Higher, Candles, 0, MODE_SMA, PRICE_CLOSE);
   return(average == INVALID_HANDLE ? INIT_FAILED : INIT_SUCCEEDED);
  }

int OnCalculate(const int total, const int done, const datetime &time[], const double &open[], const double &high[], const double &low[],
                const double &close[], const long &tick_volume[], const long &volume[], const int &spread[])
  {
   if(BarsCalculated(average) < Candles)
      return(0);                                                    // H4 is not loaded yet: ask again with the next tick
   int step = MathMax(1, PeriodSeconds(Higher) / PeriodSeconds());
   for(int i = done > 0 ? MathMax(0, done - 1 - step) : 0; i < total; i++)
     {
      Line[i] = EMPTY_VALUE;
      if(i < total - 1500)
         continue;                                                  // the last 1,500 candles are enough
      double v[1];
      if(CopyBuffer(average, 0, iBarShift(_Symbol, Higher, time[i]), 1, v) == 1)
         Line[i] = v[0];
     }
   return(total);
  }
