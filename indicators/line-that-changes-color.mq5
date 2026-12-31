// Make a line change its color. The usual mistake, and more: https://joshautomated.com/mql5-code/line-that-changes-color
#property indicator_chart_window
#property indicator_buffers 2
#property indicator_plots   1
#property indicator_type1   DRAW_COLOR_LINE
#property indicator_color1  clrMediumSeaGreen, clrTomato
#property indicator_width1  3
input int Candles = 30;
double Line[], Color[];

int OnInit()
  {
   SetIndexBuffer(0, Line, INDICATOR_DATA);
   SetIndexBuffer(1, Color, INDICATOR_COLOR_INDEX);                 // 0 = first color, 1 = second
   return(INIT_SUCCEEDED);
  }

int OnCalculate(const int total, const int done, const int begin, const double &price[])
  {
   for(int i = MathMax(0, done - 1); i < total; i++)
     {
      Line[i] = i == 0 ? price[0] : Line[i - 1] + 2.0 / (Candles + 1) * (price[i] - Line[i - 1]);
      Color[i] = i == 0 || Line[i] >= Line[i - 1] ? 0 : 1;
     }
   return(total);
  }
