// Count down to the next candle. The usual mistake, and more: https://joshautomated.com/mql5-code/countdown-to-the-next-candle
#property indicator_chart_window
#property indicator_plots 0
const string MINE = "countdown";

int OnInit()
  {
   ObjectCreate(0, MINE, OBJ_LABEL, 0, 0, 0);
   ObjectSetInteger(0, MINE, OBJPROP_CORNER, CORNER_RIGHT_LOWER);
   ObjectSetInteger(0, MINE, OBJPROP_ANCHOR, ANCHOR_RIGHT_LOWER);
   ObjectSetInteger(0, MINE, OBJPROP_XDISTANCE, 24);
   ObjectSetInteger(0, MINE, OBJPROP_YDISTANCE, 24);
   ObjectSetInteger(0, MINE, OBJPROP_FONTSIZE, 26);
   ObjectSetInteger(0, MINE, OBJPROP_COLOR, clrGold);
   ObjectSetString(0, MINE, OBJPROP_FONT, "Arial");
   ObjectSetString(0, MINE, OBJPROP_TEXT, " ");
   EventSetTimer(1);
   return(INIT_SUCCEEDED);
  }

void Show()
  {
   long left = (long)(iTime(_Symbol, _Period, 0) + PeriodSeconds() - TimeTradeServer());
   string s = left < 0 ? "closed" : left >= 3600 ? StringFormat("%d:%02d:%02d", left / 3600, left % 3600 / 60, left % 60) : StringFormat("%d:%02d", left / 60, left % 60);
   ObjectSetString(0, MINE, OBJPROP_TEXT, s);
   ChartRedraw();
  }

void OnTimer()
  {
   Show();                                                          // also when no price comes
  }

int OnCalculate(const int total, const int done, const int begin, const double &price[])
  {
   Show();
   return(total);
  }

void OnDeinit(const int reason)
  {
   EventKillTimer();
   ObjectDelete(0, MINE);
   ChartRedraw();
  }
