//+------------------------------------------------------------------+
//| BROKEN ON PURPOSE. Do not trade with it.
//| MetaEditor says: error 165: function already defined and has body
//| https://joshautomated.com/mql5-errors/function-already-defined-and-has-body
//+------------------------------------------------------------------+
void OnTick()
  {
   Print("First half, copied from one robot");
  }

void OnTick()
  {
   Print("Second half, copied from another robot");
  }
