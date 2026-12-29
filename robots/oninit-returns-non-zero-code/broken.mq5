//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaTrader says: symbol GOLD does not exist
//| MetaTrader says: tester stopped because OnInit returns non-zero code 1
//| https://joshautomated.com/mql5-errors/oninit-returns-non-zero-code
//+------------------------------------------------------------------+
input string Market = "GOLD";

int OnInit()
  {
   if(!SymbolSelect(Market, true))
      return(INIT_FAILED);
   return(INIT_SUCCEEDED);
  }

void OnTick()
  {
  }
