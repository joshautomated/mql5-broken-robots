// Draw a horizontal line. The usual mistake, and more: https://joshautomated.com/mql5-code/horizontal-line-with-a-name
#property indicator_chart_window
#property indicator_plots 0
const string MINE = "lines_";

void Line(const string name, const double price, const color c)
  {
   string n = MINE + name;
   if(ObjectFind(0, n) < 0)
     {
      ObjectCreate(0, n, OBJ_HLINE, 0, 0, price);
      ObjectSetInteger(0, n, OBJPROP_COLOR, c);
      ObjectSetInteger(0, n, OBJPROP_WIDTH, 2);
      ObjectSetString(0, n, OBJPROP_TOOLTIP, name);
     }
   ObjectSetDouble(0, n, OBJPROP_PRICE, price);                     // it exists already: only move it
  }

int OnCalculate(const int total, const int done, const int begin, const double &price[])
  {
   Line("High of yesterday", iHigh(_Symbol, PERIOD_D1, 1), clrMediumSeaGreen);
   Line("Low of yesterday", iLow(_Symbol, PERIOD_D1, 1), clrTomato);
   return(total);
  }

void OnDeinit(const int reason)
  {
   ObjectsDeleteAll(0, MINE);                                       // only what begins with our name
   ChartRedraw();
  }
