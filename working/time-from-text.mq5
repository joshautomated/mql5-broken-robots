// Turn text into a time, and back. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/time-from-text
void OnTick()
  {
   static bool told = false;
   if(told)
      return;
   told = true;
   datetime t = StringToTime("2026.12.31 14:30");
   MqlDateTime s;
   TimeToStruct(t, s);
   PrintFormat("Hour %d, minute %d, weekday %d, day %d of the year", s.hour, s.min, s.day_of_week, s.day_of_year + 1);
   datetime at = StringToTime("14:30");                             // only a time: today at 14:30
   PrintFormat("Today it is %d minutes until 14:30", (int)(at - TimeCurrent()) / 60);
   PrintFormat("Back to text: %s", TimeToString(t, TIME_DATE | TIME_MINUTES));
  }
