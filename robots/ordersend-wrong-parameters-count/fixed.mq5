//+------------------------------------------------------------------+
//| The same robot, mended.
//| In MetaTrader 5, OrderSend takes one form with everything on it.
//| The short way is the ready-made CTrade.
//| https://joshautomated.com/mql5-errors/ordersend-wrong-parameters-count
//+------------------------------------------------------------------+
#include <Trade\Trade.mqh>
CTrade trade;

void OnTick()
  {
   if(PositionsTotal() > 0)
      return;
   double price = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   if(!trade.Buy(0.10, _Symbol, price, 0, 0, "my robot"))
      Print("Not opened: ", trade.ResultRetcodeDescription());
  }
