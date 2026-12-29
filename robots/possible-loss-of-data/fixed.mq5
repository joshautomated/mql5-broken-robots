//+------------------------------------------------------------------+
//| The same robot, mended.
//| A number with decimals is put into a whole number, and the
//| decimals are thrown away. Say that you mean it, or use double.
//| https://joshautomated.com/mql5-errors/possible-loss-of-data
//+------------------------------------------------------------------+
void OnTick()
  {
   int thousands = (int)MathFloor(AccountInfoDouble(ACCOUNT_BALANCE) / 1000);
   Print(thousands);
  }
