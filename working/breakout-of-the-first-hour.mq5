// Notice the breakout of the first hour. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/breakout-of-the-first-hour
input int SessionHour = 16;                                         // 9 a.m. in New York on most brokers

void OnTick()
  {
   static datetime last = 0, done = 0;
   datetime now = iTime(_Symbol, PERIOD_H1, 0), day = iTime(_Symbol, PERIOD_D1, 0);
   if(now == last)
      return;                                                       // once per hour
   last = now;
   int back = (int)((now - day) / 3600) - SessionHour;              // how many hours ago the first one began
   if(back < 2 || done == day)
      return;                                                       // not over yet, or this day is done
   double top = iHigh(_Symbol, PERIOD_H1, back), bottom = iLow(_Symbol, PERIOD_H1, back), close = iClose(_Symbol, PERIOD_H1, 1);
   if(close <= top && close >= bottom)
      return;                                                       // still inside
   done = day;
   PrintFormat("First hour %.2f to %.2f, first close outside at %.2f, %s", bottom, top, close, close > top ? "above" : "below");
  }
