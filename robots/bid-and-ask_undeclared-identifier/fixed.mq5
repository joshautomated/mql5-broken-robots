//+------------------------------------------------------------------+
//| The same robot, mended.
//| MetaTrader 5 has no ready-made Ask and Bid. Ask the symbol for
//| its two prices.
//| https://joshautomated.com/mql5-errors
//+------------------------------------------------------------------+
void OnTick()
  {
   double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   double bid = SymbolInfoDouble(_Symbol, SYMBOL_BID);
   if(bid > 0)
      Print("Price now: ", ask);
  }
