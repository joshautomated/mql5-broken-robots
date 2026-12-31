// Split a text at the commas. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/split-a-text
input string Symbols = "XAUUSD, EURUSD,USDJPY";

int OnInit()
  {
   string part[];
   int n = StringSplit(Symbols, ',', part);
   for(int i = 0; i < n; i++)
     {
      StringTrimLeft(part[i]);
      StringTrimRight(part[i]);
      PrintFormat("Piece %d: [%s]", i + 1, part[i]);
     }
   return(INIT_SUCCEEDED);
  }

void OnTick()
  {
  }
