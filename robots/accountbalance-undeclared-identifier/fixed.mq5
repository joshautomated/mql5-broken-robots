//+------------------------------------------------------------------+
//| The same robot, mended.
//| All account numbers now come from AccountInfoDouble:
//| ACCOUNT_BALANCE, ACCOUNT_EQUITY, ACCOUNT_MARGIN_FREE.
//| https://joshautomated.com/mql5-errors/accountbalance-undeclared-identifier
//+------------------------------------------------------------------+
void OnTick()
  {
   double risk = AccountInfoDouble(ACCOUNT_BALANCE) * 0.01;
   Print("Risk: ", risk, " of ", AccountInfoDouble(ACCOUNT_EQUITY));
  }
