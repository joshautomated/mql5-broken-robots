//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: warning 50: no indicator plot defined for indicator
//| https://joshautomated.com/mql5-errors/no-indicator-plot-defined
//+------------------------------------------------------------------+
#property indicator_chart_window

int OnCalculate(const int rates_total, const int prev_calculated, const int begin, const double &price[])
  {
   return(rates_total);
  }
