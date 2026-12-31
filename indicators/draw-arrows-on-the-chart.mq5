// Draw buy and sell arrows. The usual mistake, and more: https://joshautomated.com/mql5-code/draw-arrows-on-the-chart
#property indicator_chart_window
#property indicator_buffers 4
#property indicator_plots   2
#property indicator_type1   DRAW_ARROW
#property indicator_color1  clrLime
#property indicator_width1  3
#property indicator_type2   DRAW_ARROW
#property indicator_color2  clrTomato
#property indicator_width2  3
input int FastCandles = 5;
input int SlowCandles = 13;
double Up[], Down[], Fast[], Slow[];

int OnInit()
  {
   SetIndexBuffer(0, Up, INDICATOR_DATA);
   SetIndexBuffer(1, Down, INDICATOR_DATA);
   SetIndexBuffer(2, Fast, INDICATOR_CALCULATIONS);
   SetIndexBuffer(3, Slow, INDICATOR_CALCULATIONS);
   PlotIndexSetInteger(0, PLOT_ARROW, 233);                         // signs of the font Wingdings
   PlotIndexSetInteger(1, PLOT_ARROW, 234);
   PlotIndexSetInteger(0, PLOT_ARROW_SHIFT, 18);                    // a little below the candle
   PlotIndexSetInteger(1, PLOT_ARROW_SHIFT, -18);
   return(INIT_SUCCEEDED);
  }

int OnCalculate(const int total, const int done, const datetime &time[], const double &open[], const double &high[], const double &low[],
                const double &close[], const long &tick_volume[], const long &volume[], const int &spread[])
  {
   for(int i = MathMax(0, done - 1); i < total; i++)
     {
      Fast[i] = i == 0 ? close[0] : Fast[i - 1] + 2.0 / (FastCandles + 1) * (close[i] - Fast[i - 1]);
      Slow[i] = i == 0 ? close[0] : Slow[i - 1] + 2.0 / (SlowCandles + 1) * (close[i] - Slow[i - 1]);
      Up[i] = Down[i] = EMPTY_VALUE;
      if(i < SlowCandles || i == total - 1)                         // the last candle is still open: no arrow yet
         continue;
      if(Fast[i - 1] <= Slow[i - 1] && Fast[i] > Slow[i])
         Up[i] = low[i];
      if(Fast[i - 1] >= Slow[i - 1] && Fast[i] < Slow[i])
         Down[i] = high[i];
     }
   return(total);
  }
