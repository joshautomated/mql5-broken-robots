//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaTrader says: failed modify #2 buy 0.1 XAUUSD sl: 3594.54, tp: 0.00 -> sl: 3594.54, tp: 0.00 [Invalid stops]
//| MetaTrader says: CTrade::OrderSend: modify position #2 XAUUSD (sl: 3594.54, tp: 0.00) [invalid stops]
//| https://joshautomated.com/mql5-errors/no-changes-10025
//+------------------------------------------------------------------+
#include <Trade\Trade.mqh>
CTrade trade;

void OnTick()
  {
   static int step = 0;
   if(step == 0 && trade.Buy(0.10, _Symbol, 0, SymbolInfoDouble(_Symbol, SYMBOL_BID) - 30.0))
      step = 1;
   else if(step == 1 && PositionSelect(_Symbol))
     {
      trade.PositionModify(_Symbol, PositionGetDouble(POSITION_SL), PositionGetDouble(POSITION_TP));
      step = 2;
     }
  }
