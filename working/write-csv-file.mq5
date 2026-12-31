// Write candles into a CSV file. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/write-csv-file
int OnInit()
  {
   int file = FileOpen("candles.csv", FILE_WRITE | FILE_CSV | FILE_ANSI, ',');
   if(file == INVALID_HANDLE)
     {
      PrintFormat("Not opened, error %d", GetLastError());
      return(INIT_FAILED);
     }
   MqlRates r[];
   int n = CopyRates(_Symbol, _Period, 1, 100, r);
   FileWrite(file, "time", "open", "high", "low", "close", "volume");
   for(int i = 0; i < n; i++)
      FileWrite(file, TimeToString(r[i].time), DoubleToString(r[i].open, _Digits), DoubleToString(r[i].high, _Digits),
                DoubleToString(r[i].low, _Digits), DoubleToString(r[i].close, _Digits), r[i].tick_volume);
   PrintFormat("%d candles written, %I64u bytes", n, FileSize(file));
   FileClose(file);
   return(INIT_SUCCEEDED);
  }

void OnTick()
  {
  }
