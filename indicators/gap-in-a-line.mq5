// Leave a gap in a line. The usual mistake, and more: https://joshautomated.com/mql5-code/gap-in-a-line
#property indicator_chart_window
#property indicator_buffers 2
#property indicator_plots   1
#property indicator_type1   DRAW_LINE
#property indicator_color1  clrGold
#property indicator_width1  3
input int Candles  = 20;
input int FromHour = 9;                                             // the clock of your broker
input int ToHour   = 18;
double Line[], All[];

int OnInit()
  {
   SetIndexBuffer(0, Line, INDICATOR_DATA);
   SetIndexBuffer(1, All, INDICATOR_CALCULATIONS);
   PlotIndexSetDouble(0, PLOT_EMPTY_VALUE, EMPTY_VALUE);
   return(INIT_SUCCEEDED);
  }

int OnCalculate(const int total, const int done, const datetime &time[], const double &open[], const double &high[], const double &low[],
                const double &close[], const long &tick_volume[], const long &volume[], const int &spread[])
  {
   for(int i = MathMax(0, done - 1); i < total; i++)
     {
      All[i] = i == 0 ? close[0] : All[i - 1] + 2.0 / (Candles + 1) * (close[i] - All[i - 1]);
      MqlDateTime t;
      TimeToStruct(time[i], t);
      Line[i] = t.hour >= FromHour && t.hour < ToHour ? All[i] : EMPTY_VALUE;
     }
   return(total);
  }
