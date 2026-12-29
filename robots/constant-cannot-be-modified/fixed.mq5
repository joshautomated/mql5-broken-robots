//+------------------------------------------------------------------+
//| The same robot, mended.
//| Inputs are read-only while the robot runs. Copy the input into a
//| variable and change the copy.
//| https://joshautomated.com/mql5-errors/constant-cannot-be-modified
//+------------------------------------------------------------------+
input double Lots = 0.10;

double lots;

int OnInit()
  {
   lots = Lots;
   return(INIT_SUCCEEDED);
  }

void OnTick()
  {
   if(AccountInfoDouble(ACCOUNT_BALANCE) > 5000)
      lots = 0.20;
   Print(lots);
  }
