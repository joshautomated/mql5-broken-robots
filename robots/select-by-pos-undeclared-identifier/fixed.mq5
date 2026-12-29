//+------------------------------------------------------------------+
//| The same robot, mended.
//| An open trade is a position now. Walk through them with
//| PositionsTotal and PositionGetTicket.
//| https://joshautomated.com/mql5-errors/select-by-pos-undeclared-identifier
//+------------------------------------------------------------------+
void OnTick()
  {
   for(int i = PositionsTotal() - 1; i >= 0; i--)
      if(PositionGetTicket(i) > 0)
         Print("Open trade, profit ", PositionGetDouble(POSITION_PROFIT));
  }
