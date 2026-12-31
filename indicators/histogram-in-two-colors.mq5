// Draw a histogram in two colors. The usual mistake, and more: https://joshautomated.com/mql5-code/histogram-in-two-colors
#property indicator_separate_window
#property indicator_buffers 2
#property indicator_plots   1
#property indicator_type1   DRAW_COLOR_HISTOGRAM
#property indicator_color1  clrMediumSeaGreen, clrTomato
#property indicator_width1  4
double Bar[], Color[];

int OnInit()
  {
   SetIndexBuffer(0, Bar, INDICATOR_DATA);
   SetIndexBuffer(1, Color, INDICATOR_COLOR_INDEX);
   IndicatorSetInteger(INDICATOR_DIGITS, _Digits);
   return(INIT_SUCCEEDED);
  }

int OnCalculate(const int total, const int done, const datetime &time[], const double &open[], const double &high[], const double &low[],
                const double &close[], const long &tick_volume[], const long &volume[], const int &spread[])
  {
   for(int i = MathMax(0, done - 1); i < total; i++)
     {
      Bar[i] = close[i] - open[i];
      Color[i] = Bar[i] >= 0 ? 0 : 1;
     }
   return(total);
  }
