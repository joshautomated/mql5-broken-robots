// Put your signal into a class. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/put-a-signal-into-a-class
class CTrend
  {
private:
   int m_handle;
public:
        CTrend(void) : m_handle(INVALID_HANDLE) {}
       ~CTrend(void) { if(m_handle != INVALID_HANDLE) IndicatorRelease(m_handle); }
   bool Init(const string symbol, const ENUM_TIMEFRAMES tf, const int candles)
     {
      m_handle = iMA(symbol, tf, candles, 0, MODE_EMA, PRICE_CLOSE);
      return(m_handle != INVALID_HANDLE);
     }
   int Side(void) const                                             // 1 rising, -1 falling, 0 not known yet
     {
      double v[];
      if(CopyBuffer(m_handle, 0, 1, 2, v) != 2)
         return(0);
      return(v[1] > v[0] ? 1 : -1);
     }
  };
CTrend slow, fast;

int OnInit()
  {
   return(slow.Init(_Symbol, PERIOD_D1, 20) && fast.Init(_Symbol, PERIOD_H4, 20) ? INIT_SUCCEEDED : INIT_FAILED);
  }

void OnTick()
  {
   static datetime last = 0;
   if(iTime(_Symbol, PERIOD_D1, 0) == last)
      return;
   last = iTime(_Symbol, PERIOD_D1, 0);
   PrintFormat("Day: %s, four hours: %s", slow.Side() > 0 ? "up" : "down", fast.Side() > 0 ? "up" : "down");
  }
