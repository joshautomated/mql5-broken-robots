//+------------------------------------------------------------------+
//| The same robot, mended.
//| Every broker fills orders in its own way. Ask it which one,
//| instead of typing one in.
//| https://joshautomated.com/mql5-errors/unsupported-filling-mode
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
   trade.SetTypeFillingBySymbol(_Symbol);        // asks the broker which way it wants
   trade.Buy(0.10, _Symbol, ask);
  }
