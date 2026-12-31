// Is this a hedging or a netting account. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/hedging-or-netting
bool IsHedging()
  {
   return(AccountInfoInteger(ACCOUNT_MARGIN_MODE) == ACCOUNT_MARGIN_MODE_RETAIL_HEDGING);
  }

int OnInit()
  {
   PrintFormat("This account is %s", IsHedging() ? "hedging: every trade stands on its own" : "netting: one position for each symbol");
   return(INIT_SUCCEEDED);
  }

void OnTick()
  {
  }
