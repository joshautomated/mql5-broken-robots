//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaTrader says: No price for GOLD, error 4301
//| https://joshautomated.com/mql5-errors/unknown-symbol-4301
//+------------------------------------------------------------------+
void OnTick()
  {
   static bool told = false;
   MqlTick tick;
   if(!SymbolInfoTick("GOLD", tick) && !told)
     {
      Print("No price for GOLD, error ", GetLastError());
      told = true;
     }
  }
