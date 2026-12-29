//+------------------------------------------------------------------+
//| The same robot, mended.
//| The robot may only talk to addresses that you have put on the
//| list. And the Strategy Tester never goes online at all.
//| https://joshautomated.com/mql5-errors/webrequest-function-not-allowed-4014
//+------------------------------------------------------------------+
void OnInit()
  {
   if(MQLInfoInteger(MQL_TESTER))   // the Strategy Tester has no internet
      return;
   char   nothing[], answer[];
   string headers;
   int code = WebRequest("GET", "https://example.com/news.csv", NULL, 5000, nothing, answer, headers);
   if(code == -1)
      Print("No answer, error ", GetLastError());
  }

void OnTick()
  {
  }
