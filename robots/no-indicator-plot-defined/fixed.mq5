//+------------------------------------------------------------------+
//| The same robot, mended.
//| The indicator has nothing to draw. Tell it how many lines it
//| has, and tie an array to each.
//| https://joshautomated.com/mql5-errors/no-indicator-plot-defined
//+------------------------------------------------------------------+
#property indicator_chart_window
#property indicator_buffers 1
#property indicator_plots   1
#property indicator_type1   DRAW_LINE
#property indicator_color1  clrDodgerBlue

double line[];

int OnInit()
  {
   SetIndexBuffer(0, line, INDICATOR_DATA);
   return(INIT_SUCCEEDED);
  }

int OnCalculate(const int rates_total, const int prev_calculated, const int begin, const double &price[])
  {
   for(int i = MathMax(prev_calculated - 1, 0); i < rates_total; i++)
      line[i] = price[i];
   return(rates_total);
  }
