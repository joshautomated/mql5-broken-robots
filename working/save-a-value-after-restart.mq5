// Keep a value after a restart. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/save-a-value-after-restart
string Name()                                       // one for every symbol and account
  {
   return(StringFormat("best_%s_%I64d", _Symbol, AccountInfoInteger(ACCOUNT_LOGIN)));
  }

int OnInit()
  {
   if(GlobalVariableCheck(Name()))
      PrintFormat("Welcome back, the highest price was %.2f", GlobalVariableGet(Name()));
   else
      Print("Nothing kept yet");
   return(INIT_SUCCEEDED);
  }

void OnTick()
  {
   double bid = SymbolInfoDouble(_Symbol, SYMBOL_BID);
   if(GlobalVariableCheck(Name()) && bid <= GlobalVariableGet(Name()))
      return;
   GlobalVariableSet(Name(), bid);                  // a new highest price
   static int shown = 0;
   if(shown++ < 3)
      PrintFormat("Kept: %.2f", GlobalVariableGet(Name()));
  }
