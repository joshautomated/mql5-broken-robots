# 63 broken MQL5 robots, and the same robots mended

![Two small tin robots on a workbench. One has crosses for eyes and a spring hanging out of its belly, the other one is mended and waves](img/bench.jpg)

Every robot in here is a few lines long and has exactly one mistake in it, made on purpose. Next to it lies the same robot without the mistake.

The messages are not from memory. Each pair was built with MetaEditor (build 6410), and the ones that fail while running were run in the Strategy Tester. The mended ones build with 0 errors and 0 warnings.

**Looking for your own error?** Press Ctrl+F on this page and paste the number or the words. Or use the [search field](https://joshautomated.com/mql5-errors), which understands a whole pasted line.

Newer builds of MetaEditor write `error 256: undeclared identifier 'Ask'`. Older ones wrote `'Ask' - undeclared identifier`. It is the same message.


**Need code that works from the start?** [100 small robots that run](working/README.md), one for each question: a new candle, lot size from risk, trailing stop, closing all trades and more. And [16 small indicators](indicators/README.md), each with a picture of what it draws.

## It will not build

| Message | What to do | Files |
| --- | --- | --- |
| `error 256: undeclared identifier` | MetaEditor does not know the name in quotes. It is spelt differently somewhere, lives inside other brackets, or comes from MetaTrader 4. | [broken](robots/undeclared-identifier/broken.mq5) · [fixed](robots/undeclared-identifier/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/undeclared-identifier) |
| `error 256: undeclared identifier 'Ask'` | MetaTrader 5 has no ready-made Ask and Bid. Ask the symbol for its two prices. | [broken](robots/bid-and-ask_undeclared-identifier/broken.mq5) · [fixed](robots/bid-and-ask_undeclared-identifier/fixed.mq5) · [why](https://joshautomated.com/mql5-errors) |
| `error 256: undeclared identifier 'OP_BUY'` | OP_BUY and OP_SELL are MetaTrader 4 words. In MetaTrader 5 they are ORDER_TYPE_BUY and ORDER_TYPE_SELL. | [broken](robots/op-buy-undeclared-identifier/broken.mq5) · [fixed](robots/op-buy-undeclared-identifier/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/op-buy-undeclared-identifier) |
| `error 199: wrong parameters count (OrderSend)` | In MetaTrader 5, OrderSend takes one form with everything on it. The short way is the ready-made CTrade. | [broken](robots/ordersend-wrong-parameters-count/broken.mq5) · [fixed](robots/ordersend-wrong-parameters-count/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/ordersend-wrong-parameters-count) |
| `error 256: undeclared identifier 'trade'` | Two lines at the top of the file are missing: the include, and the object itself. | [broken](robots/trade-undeclared-identifier/broken.mq5) · [fixed](robots/trade-undeclared-identifier/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/trade-undeclared-identifier) |
| `error 106: file 'Include\...mqh' not found` | The robot asks for a second file that is not on your computer, or lies in the wrong folder. | [broken](robots/include-file-not-found/broken.mq5) · [fixed](robots/include-file-not-found/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/include-file-not-found) |
| `error 199: wrong parameters count (iMA)` | In MetaTrader 5 an indicator is created once and read with CopyBuffer. The number does not come straight out of iMA. | [broken](robots/ima-wrong-parameters-count/broken.mq5) · [fixed](robots/ima-wrong-parameters-count/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/ima-wrong-parameters-count) |
| `error 241: '[' - array required (Close[1])` | Close[1] is now iClose(_Symbol, _Period, 1). The same goes for Open, High, Low, Time and Volume. | [broken](robots/close-array-required/broken.mq5) · [fixed](robots/close-array-required/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/close-array-required) |
| `error 132: open parenthesis expected (Point, Digits)` | Write _Point and _Digits, with the underscore. Point and Digits without brackets are MetaTrader 4. | [broken](robots/point-digits-open-parenthesis-expected/broken.mq5) · [fixed](robots/point-digits-open-parenthesis-expected/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/point-digits-open-parenthesis-expected) |
| `error 256: undeclared identifier 'AccountBalance'` | All account numbers now come from AccountInfoDouble: ACCOUNT_BALANCE, ACCOUNT_EQUITY, ACCOUNT_MARGIN_FREE. | [broken](robots/accountbalance-undeclared-identifier/broken.mq5) · [fixed](robots/accountbalance-undeclared-identifier/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/accountbalance-undeclared-identifier) |
| `error 256: undeclared identifier 'MarketInfo'` | MarketInfo is gone. SymbolInfoDouble and SymbolInfoInteger answer the same questions. | [broken](robots/marketinfo-undeclared-identifier/broken.mq5) · [fixed](robots/marketinfo-undeclared-identifier/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/marketinfo-undeclared-identifier) |
| `error 256: undeclared identifier 'SELECT_BY_POS'` | An open trade is a position now. Walk through them with PositionsTotal and PositionGetTicket. | [broken](robots/select-by-pos-undeclared-identifier/broken.mq5) · [fixed](robots/select-by-pos-undeclared-identifier/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/select-by-pos-undeclared-identifier) |
| `error 256: undeclared identifier 'OrderClose'` | Close a trade with trade.PositionClose(ticket). The price and the lots are looked up for you. | [broken](robots/orderclose-undeclared-identifier/broken.mq5) · [fixed](robots/orderclose-undeclared-identifier/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/orderclose-undeclared-identifier) |
| `error 256: undeclared identifier 'Hour', 'TimeHour'` | Fill an MqlDateTime with TimeCurrent, then read now.hour, now.min and now.day_of_week. | [broken](robots/hour-timehour-undeclared-identifier/broken.mq5) · [fixed](robots/hour-timehour-undeclared-identifier/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/hour-timehour-undeclared-identifier) |
| `error 256: undeclared identifier 'DoubleToStr'` | The names are written out now: DoubleToString, TimeToString, StringToDouble, StringToTime. | [broken](robots/doubletostr-undeclared-identifier/broken.mq5) · [fixed](robots/doubletostr-undeclared-identifier/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/doubletostr-undeclared-identifier) |
| `error 154: '}' - semicolon expected` | The semicolon is missing at the end of the line before the one MetaEditor points at. | [broken](robots/semicolon-expected/broken.mq5) · [fixed](robots/semicolon-expected/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/semicolon-expected) |
| `error 161: unexpected end of program` | One curly bracket is missing. Every { needs its }. | [broken](robots/unexpected-end-of-program/broken.mq5) · [fixed](robots/unexpected-end-of-program/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/unexpected-end-of-program) |
| `error 117: '}' - not all control paths return a value` | The function promises a number and sometimes ends without one. Add a return at the end. | [broken](robots/not-all-control-paths-return-a-value/broken.mq5) · [fixed](robots/not-all-control-paths-return-a-value/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/not-all-control-paths-return-a-value) |
| `error 165: function already defined and has body` | A robot can have only one OnTick. Give the two halves their own names and call both from it. | [broken](robots/function-already-defined-and-has-body/broken.mq5) · [fixed](robots/function-already-defined-and-has-body/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/function-already-defined-and-has-body) |
| `error 356: event handling function not found` | The file has no OnTick, OnInit or other door through which MetaTrader could start it. | [broken](robots/event-handling-function-not-found/broken.mq5) · [fixed](robots/event-handling-function-not-found/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/event-handling-function-not-found) |
| `error 189: 'Lots' - constant cannot be modified` | Inputs are read-only while the robot runs. Copy the input into a variable and change the copy. | [broken](robots/constant-cannot-be-modified/broken.mq5) · [fixed](robots/constant-cannot-be-modified/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/constant-cannot-be-modified) |
| `error 152: 'price' - some operator expected` | Two words stand next to each other and one of them is not known. Nearly always it is a typing mistake. | [broken](robots/some-operator-expected/broken.mq5) · [fixed](robots/some-operator-expected/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/some-operator-expected) |
| `error 125: variable already defined` | The same name is created twice in one function. Leave the type away the second time. | [broken](robots/variable-already-defined/broken.mq5) · [fixed](robots/variable-already-defined/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/variable-already-defined) |
| `error 203: invalid index value` | The size in square brackets must be a fixed number. For a size from an input, leave the brackets empty and use ArrayResize. | [broken](robots/invalid-index-value/broken.mq5) · [fixed](robots/invalid-index-value/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/invalid-index-value) |
| `error 120: 'levels' - invalid array access` | The array has two dimensions and got only one number. Give it both. | [broken](robots/invalid-array-access/broken.mq5) · [fixed](robots/invalid-array-access/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/invalid-array-access) |
| `error 262: cannot convert enum` | A setting stands in the wrong place. Compare the order with the line MetaEditor shows below the error. | [broken](robots/cannot-convert-enum/broken.mq5) · [fixed](robots/cannot-convert-enum/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/cannot-convert-enum) |
| `error 262: cannot convert 60 to enum 'ENUM_TIMEFRAMES'` | In MetaTrader 5 a timeframe has a name, not a number of minutes: PERIOD_H1. | [broken](robots/cannot-convert-to-enum/broken.mq5) · [fixed](robots/cannot-convert-to-enum/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/cannot-convert-to-enum) |
| `error 149: ')' - unexpected token` | There is a sign too many, nearly always a bracket or a comma. The first number in the message is the line, the second the place in it. | [broken](robots/unexpected-token/broken.mq5) · [fixed](robots/unexpected-token/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/unexpected-token) |
| `error 157: expression expected` | Something is missing: a number, a name, or the inside of a pair of brackets. | [broken](robots/expression-expected/broken.mq5) · [fixed](robots/expression-expected/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/expression-expected) |
| `error 145: '(' - unbalanced left parenthesis` | One round bracket was opened and never closed. Count them, or take the extra one away. | [broken](robots/unbalanced-left-parenthesis/broken.mq5) · [fixed](robots/unbalanced-left-parenthesis/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/unbalanced-left-parenthesis) |
| `error 183: illegal 'else' without matching 'if'` | More than one line belongs to the if, so they need curly brackets around them. | [broken](robots/illegal-else-without-matching-if/broken.mq5) · [fixed](robots/illegal-else-without-matching-if/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/illegal-else-without-matching-if) |
| `error 167: 'void' function returns a value` | OnTick gives nothing back. Write return; without the zero. | [broken](robots/void-function-returns-a-value/broken.mq5) · [fixed](robots/void-function-returns-a-value/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/void-function-returns-a-value) |
| `error 112: closing quote '"' expected` | A text was opened with a quotation mark and never closed. Everything after it counts as text. | [broken](robots/closing-quote-expected/broken.mq5) · [fixed](robots/closing-quote-expected/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/closing-quote-expected) |
| `error 228: name expected` | Your function has the name of something MetaTrader already knows. Give it another name. | [broken](robots/name-expected/broken.mq5) · [fixed](robots/name-expected/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/name-expected) |
| `error 256: undeclared identifier 'OpenBuy'` | The tool exists, the function you want from it does not. CTrade buys with Buy, not with OpenBuy. | [broken](robots/member-undeclared-identifier/broken.mq5) · [fixed](robots/member-undeclared-identifier/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/member-undeclared-identifier) |
| `error 199: wrong parameters count, 2 passed, but 3 requires` | PositionModify wants the stop and the target, every time. To keep the target, give it back unchanged. | [broken](robots/positionmodify-wrong-parameters-count/broken.mq5) · [fixed](robots/positionmodify-wrong-parameters-count/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/positionmodify-wrong-parameters-count) |

## It builds, with a warning

| Message | What to do | Files |
| --- | --- | --- |
| `warning 43: possible loss of data due to type conversion` | A number with decimals is put into a whole number, and the decimals are thrown away. Say that you mean it, or use double. | [broken](robots/possible-loss-of-data/broken.mq5) · [fixed](robots/possible-loss-of-data/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/possible-loss-of-data) |
| `warning 94: implicit conversion from 'long' to 'string'` | Turn the number into text yourself, with IntegerToString or DoubleToString. | [broken](robots/implicit-conversion-number-to-string/broken.mq5) · [fixed](robots/implicit-conversion-number-to-string/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/implicit-conversion-number-to-string) |
| `warning 83: return value of 'OrderSend' should be checked` | Put the call into an if, and print the code when it fails. | [broken](robots/return-value-should-be-checked/broken.mq5) · [fixed](robots/return-value-should-be-checked/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/return-value-should-be-checked) |
| `warning 62: declaration of 'period' hides global variable` | Two variables have the same name. Inside the function the outer one is invisible. Rename one of them. | [broken](robots/declaration-hides-global-variable/broken.mq5) · [fixed](robots/declaration-hides-global-variable/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/declaration-hides-global-variable) |
| `warning 69: empty controlled statement found` | There is a semicolon right after the if. The condition then controls nothing, and the next line always runs. | [broken](robots/empty-controlled-statement-found/broken.mq5) · [fixed](robots/empty-controlled-statement-found/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/empty-controlled-statement-found) |
| `warning 39: expression not boolean` | One equals sign puts a value in, two compare. Write ==. | [broken](robots/expression-not-boolean/broken.mq5) · [fixed](robots/expression-not-boolean/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/expression-not-boolean) |
| `warning 50: no indicator plot defined for indicator` | The indicator has nothing to draw. Tell it how many lines it has, and tie an array to each. | [broken](robots/no-indicator-plot-defined/broken.mq5) · [fixed](robots/no-indicator-plot-defined/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/no-indicator-plot-defined) |

## It stops while it runs

| Message | What to do | Files |
| --- | --- | --- |
| `array out of range` | The robot asked for a place in a list that does not exist. MetaTrader removes it from the chart at once. | [broken](robots/array-out-of-range/broken.mq5) · [fixed](robots/array-out-of-range/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/array-out-of-range) |
| `zero divide` | A whole number was divided by zero. MetaTrader removes the robot on the spot. Check the number before you divide. | [broken](robots/zero-divide/broken.mq5) · [fixed](robots/zero-divide/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/zero-divide) |
| `invalid pointer access` | The star in CTrade *trade makes a pointer to nothing. Create the object with new, or leave the star out. | [broken](robots/invalid-pointer-access/broken.mq5) · [fixed](robots/invalid-pointer-access/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/invalid-pointer-access) |
| `WebRequest, error 4014: function is not allowed` | The robot may only talk to addresses that you have put on the list. And the Strategy Tester never goes online at all. | [broken](robots/webrequest-function-not-allowed-4014/broken.mq5) · [fixed](robots/webrequest-function-not-allowed-4014/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/webrequest-function-not-allowed-4014) |
| `cannot load custom indicator [4802]` | The robot needs a second file, an indicator, and MetaTrader cannot find it under that name. | [broken](robots/cannot-load-custom-indicator/broken.mq5) · [fixed](robots/cannot-load-custom-indicator/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/cannot-load-custom-indicator) |
| `tester stopped because OnInit returns non-zero code` | The robot looked at something when it started, did not find it, and refused to run. | [broken](robots/oninit-returns-non-zero-code/broken.mq5) · [fixed](robots/oninit-returns-non-zero-code/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/oninit-returns-non-zero-code) |
| `error 4806: requested data not found` | CopyBuffer was asked for a value that is not there: too far back, or too early. Check what comes back before you use it. | [broken](robots/requested-data-not-found-4806/broken.mq5) · [fixed](robots/requested-data-not-found-4806/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/requested-data-not-found-4806) |
| `error 4301: unknown symbol` | Your broker calls the market by another name. Use _Symbol, the name of the chart. | [broken](robots/unknown-symbol-4301/broken.mq5) · [fixed](robots/unknown-symbol-4301/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/unknown-symbol-4301) |
| `error 5002: a file name that is not allowed` | A robot may only open files in its own folder, MQL5\Files. No drive letter, no desktop. | [broken](robots/invalid-file-name-5002/broken.mq5) · [fixed](robots/invalid-file-name-5002/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/invalid-file-name-5002) |
| `error 5004: cannot open file` | The file is not there, or another program is holding it. Look whether it exists before you open it. | [broken](robots/cannot-open-file-5004/broken.mq5) · [fixed](robots/cannot-open-file-5004/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/cannot-open-file-5004) |

## The trade is refused, or too many are made

| Message | What to do | Files |
| --- | --- | --- |
| `not enough money [market buy 50.00]` | The trade was larger than the account can carry. Let the robot work out the lot from the risk and the stop. | [broken](robots/not-enough-money/broken.mq5) · [fixed](robots/not-enough-money/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/not-enough-money) |
| `[Invalid stops]` | A buy has its stop below the price and its target above. A sell is the other way round, and both need some distance. | [broken](robots/invalid-stops/broken.mq5) · [fixed](robots/invalid-stops/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/invalid-stops) |
| `[Unsupported filling mode]` | Every broker fills orders in its own way. Ask it which one, instead of typing one in. | [broken](robots/unsupported-filling-mode/broken.mq5) · [fixed](robots/unsupported-filling-mode/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/unsupported-filling-mode) |
| `[Invalid volume]` | The lot must be at least the smallest the broker takes, and a whole number of steps. | [broken](robots/invalid-volume/broken.mq5) · [fixed](robots/invalid-volume/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/invalid-volume) |
| `[Invalid price]` | A buy limit waits below the price, a buy stop above it. Put on the wrong side, it is refused. | [broken](robots/invalid-price/broken.mq5) · [fixed](robots/invalid-price/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/invalid-price) |
| `[Invalid expiration]` | The time at which the order should end lies in the past, or the broker does not take an end time at all. | [broken](robots/invalid-expiration/broken.mq5) · [fixed](robots/invalid-expiration/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/invalid-expiration) |
| `[No changes]` | The robot moved the stop to where it already was. Look before you send. | [broken](robots/no-changes-10025/broken.mq5) · [fixed](robots/no-changes-10025/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/no-changes-10025) |
| `[Position doesn't exist]` | The trade was already closed, by its stop, by you or by the robot itself a moment ago. | [broken](robots/position-doesnt-exist-10036/broken.mq5) · [fixed](robots/position-doesnt-exist-10036/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/position-doesnt-exist-10036) |
| `stop out occurred` | The account ran out of money, the tester closed the trade and stopped on that day. | [broken](robots/stop-out-occurred/broken.mq5) · [fixed](robots/stop-out-occurred/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/stop-out-occurred) |
| `No message, but hundreds of trades` | OnTick runs on every tick, many times a minute. Without a check, a true condition opens a trade every single time. | [broken](robots/ea-opens-too-many-trades/broken.mq5) · [fixed](robots/ea-opens-too-many-trades/fixed.mq5) · [why](https://joshautomated.com/mql5-errors/ea-opens-too-many-trades) |

## MetaTrader 4 words and their new names

Old code, and code that a chat assistant wrote, mixes the two languages. These words are behind most lists of fifty errors.

| MetaTrader 4 | MetaTrader 5 |
| --- | --- |
| `Ask, Bid` | `SymbolInfoDouble(_Symbol, SYMBOL_ASK), SYMBOL_BID` |
| `Close[1], High[1], Low[1]` | `iClose(_Symbol, _Period, 1), iHigh, iLow` |
| `Point, Digits` | `_Point, _Digits` |
| `OP_BUY, OP_SELL` | `ORDER_TYPE_BUY, ORDER_TYPE_SELL` |
| `OrderSend(symbol, type, lots, ...)` | `trade.Buy(lots), trade.Sell(lots)` |
| `OrderClose(ticket, lots, ...)` | `trade.PositionClose(ticket)` |
| `OrderModify(ticket, ...)` | `trade.PositionModify(ticket, stop, target)` |
| `OrdersTotal(), OrderSelect(i, SELECT_BY_POS)` | `PositionsTotal(), PositionGetTicket(i)` |
| `iMA(..., 0) gives a number` | `iMA(...) gives a handle, CopyBuffer the number` |
| `AccountBalance(), AccountEquity()` | `AccountInfoDouble(ACCOUNT_BALANCE), ACCOUNT_EQUITY` |
| `MarketInfo(symbol, MODE_SPREAD)` | `SymbolInfoInteger(symbol, SYMBOL_SPREAD)` |
| `Hour(), DayOfWeek()` | `MqlDateTime now; TimeCurrent(now); now.hour` |
| `DoubleToStr, TimeToStr` | `DoubleToString, TimeToString` |
| `60, 1440 as a timeframe` | `PERIOD_H1, PERIOD_D1` |
| `init(), start(), deinit()` | `OnInit(), OnTick(), OnDeinit()` |
| `extern, changed by the program` | `input, read-only: copy it into a variable` |

## Good to know

- Mend the first error of the list and build again. The others are often only its echo.
- The numbers after the message are the line and the place in it.
- Dividing a whole number by zero stops a robot. Dividing a decimal by zero does not: you get `inf`, and the robot carries on with it.

None of these robots has a strategy. They are for reading and building, not for an account.

An error that is missing here? Open an issue with the message and the line it points at. Leave out account numbers and names.

MIT licence. Written by [JOSH AUTOMATED](https://joshautomated.com). MetaTrader and MQL5 are trademarks of MetaQuotes Ltd. This project is independent and is not affiliated with MetaQuotes.
