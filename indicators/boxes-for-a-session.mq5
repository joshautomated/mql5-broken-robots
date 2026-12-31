// Draw a box around a trading session. The usual mistake, and more: https://joshautomated.com/mql5-code/boxes-for-a-session
#property indicator_chart_window
#property indicator_plots 0
input int   FromHour = 10;                                          // London, on the clock of most brokers
input int   ToHour   = 19;
input int   Days     = 10;
input color Fill     = C'26,46,92';
const string MINE = "box_";

int OnCalculate(const int total, const int done, const datetime &time[], const double &open[], const double &high[], const double &low[],
                const double &close[], const long &tick_volume[], const long &volume[], const int &spread[])
  {
   if(total == done)
      return(total);
   for(int d = 0; d < Days; d++)
     {
      datetime day = iTime(_Symbol, PERIOD_D1, d), from = day + FromHour * 3600, to = day + ToHour * 3600 - 1;
      double top = 0, bottom = DBL_MAX;
      for(int i = total - 1; i >= 0 && time[i] >= from; i--)
         if(time[i] <= to)
           {
            top = MathMax(top, high[i]);
            bottom = MathMin(bottom, low[i]);
           }
      string n = MINE + TimeToString(day, TIME_DATE);
      ObjectDelete(0, n);
      if(top == 0 || !ObjectCreate(0, n, OBJ_RECTANGLE, 0, from, top, to, bottom))
         continue;
      ObjectSetInteger(0, n, OBJPROP_COLOR, Fill);
      ObjectSetInteger(0, n, OBJPROP_FILL, true);
      ObjectSetInteger(0, n, OBJPROP_BACK, true);
     }
   return(total);
  }

void OnDeinit(const int reason)
  {
   ObjectsDeleteAll(0, MINE);
   ChartRedraw();
  }
