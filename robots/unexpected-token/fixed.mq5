//+------------------------------------------------------------------+
//| The same robot, mended.
//| There is a sign too many, nearly always a bracket or a comma.
//| The first number in the message is the line, the second the
//| place in it.
//| https://joshautomated.com/mql5-errors/unexpected-token
//+------------------------------------------------------------------+
void OnTick()
  {
   double spread = SymbolInfoDouble(_Symbol, SYMBOL_ASK) - SymbolInfoDouble(_Symbol, SYMBOL_BID);
   Print(spread);
  }
