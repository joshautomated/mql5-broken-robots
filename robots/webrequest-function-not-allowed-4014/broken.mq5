//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaTrader says: No answer, error 4014
//| https://joshautomated.com/mql5-errors/webrequest-function-not-allowed-4014
//+------------------------------------------------------------------+
void OnInit()
  {
   char   nothing[], answer[];
   string headers;
   int code = WebRequest("GET", "https://example.com/news.csv", NULL, 5000, nothing, answer, headers);
   if(code == -1)
      Print("No answer, error ", GetLastError());
  }

void OnTick()
  {
  }
