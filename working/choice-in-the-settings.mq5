// A list to choose from in the settings. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/choice-in-the-settings
enum ENUM_DIRECTION
  {
   BOTH = 0,         // Buy and sell
   ONLY_BUY = 1,     // Only buy
   ONLY_SELL = 2     // Only sell
  };

input group          "What it may do"
input ENUM_DIRECTION Direction = ONLY_BUY;   // Direction of the trades

int OnInit()
  {
   PrintFormat("Chosen: %s, that is number %d", EnumToString(Direction), (int)Direction);
   PrintFormat("May it sell? %s", Direction != ONLY_BUY ? "yes" : "no");
   return(INIT_SUCCEEDED);
  }

void OnTick()
  {
  }
