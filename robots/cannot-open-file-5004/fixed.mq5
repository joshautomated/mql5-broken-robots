//+------------------------------------------------------------------+
//| The same robot, mended.
//| The file is not there, or another program is holding it. Look
//| whether it exists before you open it.
//| https://joshautomated.com/mql5-errors/cannot-open-file-5004
//+------------------------------------------------------------------+
int OnInit()
  {
   if(!FileIsExist("settings.csv"))
     {
      Print("Put settings.csv into MQL5, Files. Until then I use the inputs.");
      return(INIT_SUCCEEDED);
     }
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
