// Random numbers that you can repeat. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/random-number
input int Start = 2027;                                             // the same start, the same numbers

double Random()
  {
   return(MathRand() / 32768.0);                                    // from 0 up to, but never quite, 1
  }

int Dice()
  {
   return(1 + (int)(Random() * 6));
  }

void OnTick()
  {
   static bool told = false;
   if(told)
      return;
   told = true;
   for(int round = 1; round <= 2; round++)
     {
      MathSrand(Start);
      string row = "";
      for(int i = 0; i < 8; i++)
         row += (string)Dice() + " ";
      PrintFormat("Round %d: %s", round, row);
     }
  }
