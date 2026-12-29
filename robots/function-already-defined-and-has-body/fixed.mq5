//+------------------------------------------------------------------+
//| The same robot, mended.
//| A robot can have only one OnTick. Give the two halves their own
//| names and call both from it.
//| https://joshautomated.com/mql5-errors/function-already-defined-and-has-body
//+------------------------------------------------------------------+
void FirstHalf()
  {
   Print("First half, copied from one robot");
  }

void SecondHalf()
  {
   Print("Second half, copied from another robot");
  }

void OnTick()
  {
   FirstHalf();
   SecondHalf();
  }
