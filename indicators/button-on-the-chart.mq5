// Put a button on the chart. The usual mistake, and more: https://joshautomated.com/mql5-code/button-on-the-chart
#property indicator_chart_window
#property indicator_plots 0
const string BUTTON = "press_me", LINE = "press_me_line";

int OnInit()
  {
   ObjectCreate(0, BUTTON, OBJ_BUTTON, 0, 0, 0);
   ObjectSetInteger(0, BUTTON, OBJPROP_XDISTANCE, 24);
   ObjectSetInteger(0, BUTTON, OBJPROP_YDISTANCE, 40);
   ObjectSetInteger(0, BUTTON, OBJPROP_XSIZE, 250);
   ObjectSetInteger(0, BUTTON, OBJPROP_YSIZE, 48);
   ObjectSetInteger(0, BUTTON, OBJPROP_FONTSIZE, 14);
   ObjectSetInteger(0, BUTTON, OBJPROP_COLOR, clrWhite);
   ObjectSetInteger(0, BUTTON, OBJPROP_BGCOLOR, C'36,84,180');
   ObjectSetInteger(0, BUTTON, OBJPROP_BORDER_COLOR, C'36,84,180');
   ObjectSetString(0, BUTTON, OBJPROP_TEXT, "High of yesterday");
   return(INIT_SUCCEEDED);
  }

void Show(const bool on)
  {
   ObjectDelete(0, LINE);
   if(on)
     {
      ObjectCreate(0, LINE, OBJ_HLINE, 0, 0, iHigh(_Symbol, PERIOD_D1, 1));
      ObjectSetInteger(0, LINE, OBJPROP_COLOR, clrGold);
      ObjectSetInteger(0, LINE, OBJPROP_WIDTH, 3);
     }
   ChartRedraw();
  }

void OnChartEvent(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(id == CHARTEVENT_OBJECT_CLICK && sparam == BUTTON)
      Show(ObjectGetInteger(0, BUTTON, OBJPROP_STATE));
  }

int OnCalculate(const int total, const int done, const int begin, const double &price[])
  {
   return(total);
  }

void OnDeinit(const int reason)
  {
   ObjectDelete(0, BUTTON);
   ObjectDelete(0, LINE);
   ChartRedraw();
  }
