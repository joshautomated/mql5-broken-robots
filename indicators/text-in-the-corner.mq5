// Write text into a corner of the chart. The usual mistake, and more: https://joshautomated.com/mql5-code/text-in-the-corner
#property indicator_chart_window
#property indicator_plots 0
const string MINE = "corner_";

void Text(const int row, const string text, const color c)
  {
   string n = MINE + (string)row;
   if(ObjectFind(0, n) < 0)
     {
      ObjectCreate(0, n, OBJ_LABEL, 0, 0, 0);
      ObjectSetInteger(0, n, OBJPROP_CORNER, CORNER_RIGHT_UPPER);
      ObjectSetInteger(0, n, OBJPROP_ANCHOR, ANCHOR_RIGHT_UPPER);   // both on the right
      ObjectSetInteger(0, n, OBJPROP_XDISTANCE, 20);
      ObjectSetInteger(0, n, OBJPROP_YDISTANCE, 20 + 34 * row);
      ObjectSetInteger(0, n, OBJPROP_FONTSIZE, 16);
      ObjectSetString(0, n, OBJPROP_FONT, "Arial");
     }
   ObjectSetString(0, n, OBJPROP_TEXT, text);
   ObjectSetInteger(0, n, OBJPROP_COLOR, c);
  }

int OnCalculate(const int total, const int done, const int begin, const double &price[])
  {
   double from = iClose(_Symbol, PERIOD_D1, 1), now = iClose(_Symbol, PERIOD_D1, 0);
   double percent = from > 0 ? 100 * (now / from - 1) : 0;
   Text(0, StringFormat("Spread %d points", (int)SymbolInfoInteger(_Symbol, SYMBOL_SPREAD)), clrSilver);
   Text(1, StringFormat("Today %+.2f%%", percent), percent >= 0 ? clrMediumSeaGreen : clrTomato);
   return(total);
  }

void OnDeinit(const int reason)
  {
   ObjectsDeleteAll(0, MINE);
   ChartRedraw();
  }
