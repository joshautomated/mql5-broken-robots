// Read a value out of JSON. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/read-a-value-from-json
string Value(const string json, const string name)
  {
   string key = "\"" + name + "\"";                                 // with the quotes
   int at = StringFind(json, key);
   if(at < 0)
      return("");
   at = StringFind(json, ":", at + StringLen(key)) + 1;
   while(StringGetCharacter(json, at) == ' ')
      at++;
   bool text = StringGetCharacter(json, at) == '"';
   if(text)
      at++;
   int to = at, all = StringLen(json);
   while(to < all)
     {
      ushort c = StringGetCharacter(json, to);
      if(text ? c == '"' : c == ',' || c == '}' || c == ']' || c == ' ')
         break;
      to++;
     }
   return(StringSubstr(json, at, to - at));
  }

void OnTick()
  {
   static bool told = false;
   if(told)
      return;
   told = true;
   string answer = "{\"symbol\": \"XAUUSD\", \"price_open\": 3561.20, \"price\": 3568.45, \"side\": \"buy\"}";
   double price = StringToDouble(Value(answer, "price"));
   PrintFormat("symbol: %s", Value(answer, "symbol"));
   PrintFormat("price: %.2f", price);
   PrintFormat("side: %s", Value(answer, "side"));
  }
