//+------------------------------------------------------------------+
//| The same robot, mended.
//| Your broker calls the market by another name. Use _Symbol, the
//| name of the chart.
//| https://joshautomated.com/mql5-errors/unknown-symbol-4301
//+------------------------------------------------------------------+
void OnTick()
  {
   MqlTick tick;
   if(!SymbolInfoTick(_Symbol, tick))           // the name of the chart, whatever the broker calls it
      Print("No price, error ", GetLastError());
  }
