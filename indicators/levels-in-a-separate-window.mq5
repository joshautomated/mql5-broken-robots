// Put levels into a window of its own. The usual mistake, and more: https://joshautomated.com/mql5-code/levels-in-a-separate-window
#property indicator_separate_window
#property indicator_minimum    0
#property indicator_maximum    100
#property indicator_level1     20
#property indicator_level2     80
#property indicator_levelcolor clrSlateGray
#property indicator_buffers    1
#property indicator_plots      1
#property indicator_type1      DRAW_LINE
#property indicator_color1     clrGold
#property indicator_width1     2
input int Candles = 20;
double Place[];

int OnInit()
  {
   SetIndexBuffer(0, Place, INDICATOR_DATA);
   PlotIndexSetInteger(0, PLOT_DRAW_BEGIN, Candles - 1);
   return(INIT_SUCCEEDED);
  }

int OnCalculate(const int total, const int done, const datetime &time[], const double &open[], const double &high[], const double &low[],
                const double &close[], const long &tick_volume[], const long &volume[], const int &spread[])
  {
   for(int i = MathMax(Candles - 1, done - 1); i < total; i++)
     {
      double top = high[i], bottom = low[i];
      for(int k = 1; k < Candles; k++)
        {
         top = MathMax(top, high[i - k]);
         bottom = MathMin(bottom, low[i - k]);
        }
      Place[i] = top > bottom ? 100 * (close[i] - bottom) / (top - bottom) : 50;   // 0 = at the low, 100 = at the high
     }
   return(total);
  }
