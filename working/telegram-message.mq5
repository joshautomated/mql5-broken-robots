// Send a Telegram message. What it printed, and the usual mistake: https://joshautomated.com/mql5-code/telegram-message
input string Token = "";      // from @BotFather
input string Chat  = "";      // the number of your chat

bool Telegram(const string text)
  {
   string url = "https://api.telegram.org/bot" + Token + "/sendMessage";
   string body = "chat_id=" + Chat + "&text=" + text;          // plain words; other signs have to be encoded
   char data[], answer[];
   string headers;
   StringToCharArray(body, data, 0, StringLen(body), CP_UTF8);
   ResetLastError();
   int code = WebRequest("POST", url, "Content-Type: application/x-www-form-urlencoded\r\n", 5000, data, answer, headers);
   if(code == 200)
      return(true);
   PrintFormat("Not sent: answer %d, error %d", code, GetLastError());
   return(false);
  }

int OnInit()
  {
   Telegram("The robot has started");
   return(INIT_SUCCEEDED);
  }

void OnTick()
  {
  }
