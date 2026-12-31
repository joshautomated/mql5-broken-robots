// Choose the right filling mode. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/filling-mode
ENUM_ORDER_TYPE_FILLING FillingOf(const string symbol)
  {
   long mode = SymbolInfoInteger(symbol, SYMBOL_FILLING_MODE);
   if((mode & SYMBOL_FILLING_FOK) != 0)
      return(ORDER_FILLING_FOK);        // all of it or nothing
   if((mode & SYMBOL_FILLING_IOC) != 0)
      return(ORDER_FILLING_IOC);        // what is there now, the rest is dropped
   return(ORDER_FILLING_RETURN);        // the rest stays as an order
  }

int OnInit()
  {
   PrintFormat("%s takes %s", _Symbol, EnumToString(FillingOf(_Symbol)));
   return(INIT_SUCCEEDED);
  }

void OnTick()
  {
  }
