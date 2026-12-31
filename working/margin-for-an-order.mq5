// Is there enough margin for this order. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/margin-for-an-order
bool EnoughMargin(const double lots, double &need)
  {
   need = 0;
   if(!OrderCalcMargin(ORDER_TYPE_BUY, _Symbol, lots, SymbolInfoDouble(_Symbol, SYMBOL_ASK), need))
      return(false);
   return(need < AccountInfoDouble(ACCOUNT_MARGIN_FREE) * 0.8);        // leave a fifth free
  }

void OnTick()
  {
   static bool done = false;
   if(done)
      return;
   done = true;
   double tries[] = {0.10, 1.00, 10.00, 50.00};
   for(int i = 0; i < ArraySize(tries); i++)
     {
      double need = 0;
      bool ok = EnoughMargin(tries[i], need);
      PrintFormat("%.2f lots need %.2f: %s", tries[i], need, ok ? "fine" : "too much");
     }
  }
