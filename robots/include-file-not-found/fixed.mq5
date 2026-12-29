//+------------------------------------------------------------------+
//| The same robot, mended.
//| The robot asks for a second file that is not on your computer,
//| or lies in the wrong folder.
//| https://joshautomated.com/mql5-errors/include-file-not-found
//+------------------------------------------------------------------+
// The file must really be there: MQL5\Include\MyTools\RiskManager.mqh
// Or put it beside the robot and use quotes: #include "RiskManager.mqh"
#include <Trade\Trade.mqh>

void OnTick()
  {
   Print("Hello");
  }
