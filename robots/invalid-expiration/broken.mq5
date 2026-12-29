//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaTrader says: failed buy limit 0.1 XAUUSD at 3604.60 [Invalid expiration]
//| MetaTrader says: CTrade::OrderSend: buy limit 0.10 XAUUSD at 3604.60 [invalid expiration]
//| https://joshautomated.com/mql5-errors/invalid-expiration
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
   trade.BuyLimit(0.10, ask - 20.0, _Symbol, 0, 0, ORDER_TIME_SPECIFIED, TimeCurrent() - 60);
  }
