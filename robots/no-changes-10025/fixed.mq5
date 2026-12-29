//+------------------------------------------------------------------+
//| The same robot, mended.
//| The robot moved the stop to where it already was. Look before
//| you send.
//| https://joshautomated.com/mql5-errors/no-changes-10025
//+------------------------------------------------------------------+
#include <Trade\Trade.mqh>
CTrade trade;

void MoveStop(double wanted)
  {
   if(!PositionSelect(_Symbol))
      return;
   wanted = NormalizeDouble(wanted, _Digits);
   if(MathAbs(wanted - PositionGetDouble(POSITION_SL)) < _Point)
      return;                                   // it is there already
   trade.PositionModify(_Symbol, wanted, PositionGetDouble(POSITION_TP));
  }

void OnTick()
  {
   static int step = 0;
   if(step == 0 && trade.Buy(0.10, _Symbol, 0, SymbolInfoDouble(_Symbol, SYMBOL_BID) - 30.0))
      step = 1;
   else if(step == 1 && PositionSelect(_Symbol))
     {
      MoveStop(PositionGetDouble(POSITION_SL));
      step = 2;
     }
  }
