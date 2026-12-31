// Stop loss from the ATR. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/atr-stop-loss
input int    Length = 14;
input double Times  = 2.0;    // how many ATR away
int atr = INVALID_HANDLE;

int OnInit()
  {
   atr = iATR(_Symbol, _Period, Length);
   return(atr == INVALID_HANDLE ? INIT_FAILED : INIT_SUCCEEDED);
  }

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, _Period, 0) == last)
      return;
   last = iTime(_Symbol, _Period, 0);

   double v[];
   if(CopyBuffer(atr, 0, 1, 1, v) != 1)
      return;
   double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   double stop = NormalizeDouble(ask - Times * v[0], _Digits);
   PrintFormat("ATR %.2f: a buy at %.2f has its stop at %.2f", v[0], ask, stop);
  }
