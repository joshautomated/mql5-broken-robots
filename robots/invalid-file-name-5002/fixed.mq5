//+------------------------------------------------------------------+
//| The same robot, mended.
//| A robot may only open files in its own folder, MQL5\Files. No
//| drive letter, no desktop.
//| https://joshautomated.com/mql5-errors/invalid-file-name-5002
//+------------------------------------------------------------------+
int OnInit()
  {
   string name = "settings.csv";                // lies in MQL5\Files, no drive letter
   int file = FileOpen(name, FILE_WRITE | FILE_READ | FILE_CSV);
   if(file == INVALID_HANDLE)
      Print("File not opened, error ", GetLastError());
   else
      FileClose(file);
   return(INIT_SUCCEEDED);
  }

void OnTick()
  {
  }
