// Write your first custom indicator. The usual mistake, and more: https://joshautomated.com/mql5-code/custom-indicator-with-one-line
#property indicator_chart_window
#property indicator_buffers 1
#property indicator_plots   1
#property indicator_type1   DRAW_LINE
#property indicator_color1  clrGold
#property indicator_width1  3
input int Candles = 20;
double Line[];

int OnInit()
  {
   SetIndexBuffer(0, Line, INDICATOR_DATA);
   PlotIndexSetInteger(0, PLOT_DRAW_BEGIN, Candles - 1);
   PlotIndexSetString(0, PLOT_LABEL, "Average of " + (string)Candles);
   return(INIT_SUCCEEDED);
  }

int OnCalculate(const int total, const int done, const int begin, const double &price[])
  {
   for(int i = MathMax(Candles - 1, done - 1); i < total; i++)      // only what is new
     {
      double sum = 0;
      for(int k = 0; k < Candles; k++)
         sum += price[i - k];
      Line[i] = sum / Candles;
     }
   return(total);
  }
