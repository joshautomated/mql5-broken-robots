//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaTrader says: position stop out triggered at -85.67% [#2 sell 2 XAUUSD 3624.54]
//| MetaTrader says: stop out occurred on 21% of testing interval
//| https://joshautomated.com/mql5-errors/stop-out-occurred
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
   trade.Sell(2.0);                               // no stop, far too big for the account
  }
