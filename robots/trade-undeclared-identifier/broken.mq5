//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: error 256: undeclared identifier 'trade'
//| https://joshautomated.com/mql5-errors/trade-undeclared-identifier
//+------------------------------------------------------------------+
void OnTick()
  {
   if(PositionsTotal() == 0)
      trade.Buy(0.10);
  }
