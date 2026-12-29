//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaTrader says: File not opened, error 5002
//| https://joshautomated.com/mql5-errors/invalid-file-name-5002
//+------------------------------------------------------------------+
int OnInit()
  {
   int file = FileOpen("C:\\Trades\\settings.csv", FILE_READ | FILE_CSV);
   if(file == INVALID_HANDLE)
      Print("File not opened, error ", GetLastError());
   return(INIT_SUCCEEDED);
  }

void OnTick()
  {
  }
