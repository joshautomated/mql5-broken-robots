//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaTrader says: File not opened, error 5004
//| https://joshautomated.com/mql5-errors/cannot-open-file-5004
//+------------------------------------------------------------------+
int OnInit()
  {
   int file = FileOpen("settings.csv", FILE_READ | FILE_CSV);
   if(file == INVALID_HANDLE)
      Print("File not opened, error ", GetLastError());
   else
      FileClose(file);
   return(INIT_SUCCEEDED);
  }

void OnTick()
  {
  }
