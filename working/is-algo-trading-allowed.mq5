// May the robot trade at all. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/is-algo-trading-allowed
string WhyNot()
  {
   if(!TerminalInfoInteger(TERMINAL_CONNECTED))
      return("there is no connection to the broker");
   if(!TerminalInfoInteger(TERMINAL_TRADE_ALLOWED))
      return("the Algo Trading button is off");
   if(!MQLInfoInteger(MQL_TRADE_ALLOWED))
      return("Allow Algo Trading is not ticked for this robot");
   if(!AccountInfoInteger(ACCOUNT_TRADE_ALLOWED))
      return("the account may only look, perhaps an investor password");
   if(!AccountInfoInteger(ACCOUNT_TRADE_EXPERT))
      return("the broker does not allow robots on this account");
   if(SymbolInfoInteger(_Symbol, SYMBOL_TRADE_MODE) != SYMBOL_TRADE_MODE_FULL)
      return("this symbol cannot be traded both ways now");
   return("");
  }

int OnInit()
  {
   string why = WhyNot();
   if(why == "")
      Print("All switches are on, the robot may trade");
   else
      PrintFormat("No trades: %s", why);
   return(INIT_SUCCEEDED);
  }

void OnTick()
  {
  }
