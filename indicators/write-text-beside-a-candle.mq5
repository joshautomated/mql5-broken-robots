// Write text beside a candle. The usual mistake, and more: https://joshautomated.com/mql5-code/write-text-beside-a-candle
#property indicator_chart_window
#property indicator_plots 0
input int Candles = 30;
const string MINE = "beside_";

void Mark(const string name, const datetime t, const double price, const bool above)
  {
   string n = MINE + name;
   if(ObjectFind(0, n) < 0)
     {
      ObjectCreate(0, n, OBJ_TEXT, 0, t, price);
      ObjectSetInteger(0, n, OBJPROP_FONTSIZE, 14);
      ObjectSetInteger(0, n, OBJPROP_COLOR, clrGold);
      ObjectSetInteger(0, n, OBJPROP_ANCHOR, above ? ANCHOR_LOWER : ANCHOR_UPPER);   // the point lies under or over the text
     }
   ObjectMove(0, n, 0, t, price);
   ObjectSetString(0, n, OBJPROP_TEXT, name + " " + DoubleToString(price, _Digits));
  }

int OnCalculate(const int total, const int done, const datetime &time[], const double &open[], const double &high[], const double &low[],
                const double &close[], const long &tick_volume[], const long &volume[], const int &spread[])
  {
   if(total < Candles)
      return(0);
   int top = ArrayMaximum(high, total - Candles, Candles), bottom = ArrayMinimum(low, total - Candles, Candles);
   Mark("Highest", time[top], high[top], true);
   Mark("Lowest", time[bottom], low[bottom], false);
   return(total);
  }

void OnDeinit(const int reason)
  {
   ObjectsDeleteAll(0, MINE);
   ChartRedraw();
  }
