// Fill the space between two lines. The usual mistake, and more: https://joshautomated.com/mql5-code/fill-between-two-lines
#property indicator_chart_window
#property indicator_buffers 2
#property indicator_plots   1
#property indicator_type1   DRAW_FILLING
#property indicator_color1  C'34,96,78', C'112,48,52'
input int FastCandles = 12;
input int SlowCandles = 48;
double Fast[], Slow[];

int OnInit()
  {
   SetIndexBuffer(0, Fast, INDICATOR_DATA);
   SetIndexBuffer(1, Slow, INDICATOR_DATA);
   return(INIT_SUCCEEDED);
  }

int OnCalculate(const int total, const int done, const int begin, const double &price[])
  {
   for(int i = MathMax(0, done - 1); i < total; i++)
     {
      Fast[i] = i == 0 ? price[0] : Fast[i - 1] + 2.0 / (FastCandles + 1) * (price[i] - Fast[i - 1]);
      Slow[i] = i == 0 ? price[0] : Slow[i - 1] + 2.0 / (SlowCandles + 1) * (price[i] - Slow[i - 1]);
     }
   return(total);
  }
