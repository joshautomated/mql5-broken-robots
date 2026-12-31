// Write 1234567.8 as 1,234,567.80. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/number-with-thousands-separators
string Money(const double x, const int digits = 2)
  {
   string s = DoubleToString(MathAbs(x), digits);
   int point = StringFind(s, ".");
   if(point < 0)
      point = StringLen(s);
   for(int i = point - 3; i > 0; i -= 3)
      s = StringSubstr(s, 0, i) + "," + StringSubstr(s, i);
   return((x < 0 ? "-" : "") + s);
  }

void OnTick()
  {
   static bool told = false;
   if(told)
      return;
   told = true;
   PrintFormat("Balance: %s", Money(AccountInfoDouble(ACCOUNT_BALANCE)));
   PrintFormat("A large one: %s", Money(1234567.8));
   PrintFormat("A loss: %s", Money(-98765.432, 1));
  }
