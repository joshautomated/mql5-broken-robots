//+------------------------------------------------------------------+
//| The same robot, mended.
//| The robot looked at something when it started, did not find it,
//| and refused to run.
//| https://joshautomated.com/mql5-errors/oninit-returns-non-zero-code
//+------------------------------------------------------------------+
input string Market = "";                       // empty: the market of the chart

int OnInit()
  {
   string name = (Market == "") ? _Symbol : Market;
   if(!SymbolSelect(name, true))
     {
      Print("Your broker has no market called ", name, ". Look in Market Watch.");
      return(INIT_FAILED);
     }
   return(INIT_SUCCEEDED);
  }

void OnTick()
  {
  }
