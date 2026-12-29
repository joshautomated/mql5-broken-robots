//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaTrader says: failed market buy 0.1 XAUUSD sl: 3629.60 tp: 3614.60 [Invalid stops]
//| MetaTrader says: CTrade::OrderSend: market buy 0.10 XAUUSD sl: 3629.60 tp: 3614.60 [invalid stops]
//| https://joshautomated.com/mql5-errors/invalid-stops
//+------------------------------------------------------------------+
#include <Trade\Trade.mqh>
CTrade trade;

void OnTick()
  {
   static bool sent = false;
   if(sent)
      return;
   sent = true;
   double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   trade.Buy(0.10, _Symbol, ask, ask + 5.0, ask - 10.0);
  }
