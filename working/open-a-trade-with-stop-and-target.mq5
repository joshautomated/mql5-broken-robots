// Open a trade with stop loss and take profit. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/open-a-trade-with-stop-and-target
#include <Trade/Trade.mqh>
input double Lots   = 0.10;
input int    Stop   = 1000;   // points
input int    Target = 2000;   // points
input ulong  Magic  = 2027;   // the robot's own number
CTrade trade;

int OnInit()
  {
   trade.SetExpertMagicNumber(Magic);
   trade.SetTypeFillingBySymbol(_Symbol);
   return(INIT_SUCCEEDED);
  }

void OnTick()
  {
   if(PositionsTotal() > 0)
      return;                                      // one at a time
   double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   double sl = NormalizeDouble(ask - Stop * _Point, _Digits);
   double tp = NormalizeDouble(ask + Target * _Point, _Digits);
   trade.Buy(Lots, _Symbol, ask, sl, tp);
   if(trade.ResultRetcode() == TRADE_RETCODE_DONE)
      PrintFormat("Bought at %.2f, stop %.2f, target %.2f", trade.ResultPrice(), sl, tp);
   else
      PrintFormat("Not taken: %d %s", trade.ResultRetcode(), trade.ResultRetcodeDescription());
  }
