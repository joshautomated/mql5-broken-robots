// Donchian channel: highest and lowest of N candles. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/donchian-channel
input int Candles = 20;

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, _Period, 0) == last)
      return;
   last = iTime(_Symbol, _Period, 0);
   double top = iHigh(_Symbol, _Period, iHighest(_Symbol, _Period, MODE_HIGH, Candles, 2));   // from candle 2 on
   double bottom = iLow(_Symbol, _Period, iLowest(_Symbol, _Period, MODE_LOW, Candles, 2));
   double close = iClose(_Symbol, _Period, 1);
   if(close > top)
      PrintFormat("Closed at %.2f, above the channel (%.2f to %.2f)", close, bottom, top);
   if(close < bottom)
      PrintFormat("Closed at %.2f, below the channel (%.2f to %.2f)", close, bottom, top);
  }
