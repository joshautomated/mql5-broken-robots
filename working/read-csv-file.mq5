// Read a CSV file. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/read-csv-file
int OnInit()
  {
   int out = FileOpen("levels.csv", FILE_WRITE | FILE_CSV | FILE_ANSI, ',');   // a small file to read
   if(out == INVALID_HANDLE)
      return(INIT_FAILED);
   FileWrite(out, "name", "price");
   FileWrite(out, "first", 3600.5);
   FileWrite(out, "second", 3655.0);
   FileClose(out);

   int in = FileOpen("levels.csv", FILE_READ | FILE_CSV | FILE_ANSI, ',');
   if(in == INVALID_HANDLE)
     {
      PrintFormat("Not opened, error %d", GetLastError());
      return(INIT_FAILED);
     }
   while(!FileIsLineEnding(in) && !FileIsEnding(in))
      FileReadString(in);                                                     // skip the first line
   while(!FileIsEnding(in))
     {
      string name = FileReadString(in);
      double price = StringToDouble(FileReadString(in));
      if(name != "")
         PrintFormat("Level %s stands at %.2f", name, price);
     }
   FileClose(in);
   return(INIT_SUCCEEDED);
  }

void OnTick()
  {
  }
