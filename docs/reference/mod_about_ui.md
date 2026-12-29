# Build the About tab

Builds what each tab shows and how its numbers are calculated, from
[`get_about_text()`](https://sedzinfo.github.io/golemstockindices/reference/get_about_text.md).

## Usage

``` r
mod_about_ui(id)
```

## Arguments

- id:

  module namespace id

## Value

`div` of Shiny UI elements

## Details

The text holds an example of the linear and log axes of the Compare tab
where it marks its place.

## Examples

``` r
shiny::fluidPage(golemstockindices:::mod_about_ui(id = "about"))
#> <div class="container-fluid">
#>   <div class="about">
#>     <p>Stock Market Indices shows the daily prices of the major stock market indices of the Americas, Europe, Africa and Asia-Pacific, from <a href="https://finance.yahoo.com" target="_blank" rel="noopener">Yahoo Finance</a>. This page explains what each index measures, what each tab shows and how its numbers are calculated. The CSV button of each tab downloads the data behind it, unrounded. The app is for exploring market data; it is not investment advice.</p>
#> <p><strong>On this page:</strong> <a href="#about-indices">The indices</a> · <a href="#about-overview">Overview</a> · <a href="#about-performance">Performance</a> · <a href="#about-timeseries">Timeseries</a> · <a href="#about-compare">Compare</a> · <a href="#about-scales">Linear and log scales</a> · <a href="#about-calendar">Returns calendar</a> · <a href="#about-seasonality">Seasonality</a> · <a href="#about-volatility">Volatility</a> · <a href="#about-drawdowns">Drawdowns</a> · <a href="#about-data">Data and updates</a></p>
#> <h3 id="about-indices">The indices</h3>
#> <p>A stock market index follows the prices of a basket of shares as one number, in points. Its level means nothing by itself, as each index started at a number of its own choosing; its changes, in percent, are what count.</p>
#> <table>
#> <thead>
#> <tr>
#> <th>Index</th>
#> <th>What it follows</th>
#> <th>Weighted by</th>
#> </tr>
#> </thead>
#> <tbody>
#> <tr>
#> <td>S&amp;P 500</td>
#> <td>500 large US companies</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>Dow Jones</td>
#> <td>30 large US companies</td>
#> <td>share price</td>
#> </tr>
#> <tr>
#> <td>Nasdaq Composite</td>
#> <td>the thousands of companies listed on the Nasdaq exchange, many of them in technology</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>Nasdaq-100</td>
#> <td>the 100 largest companies listed on the Nasdaq exchange, other than banks and other financial companies</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>NYSE Composite</td>
#> <td>all the common stocks listed on the New York Stock Exchange, about 1,900 companies</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>Russell 2000</td>
#> <td>2,000 smaller US companies</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>VIX</td>
#> <td>the volatility of the S&amp;P 500 that traders expect over the next 30 days, from the prices of its options</td>
#> <td>–</td>
#> </tr>
#> <tr>
#> <td>S&amp;P/TSX Composite</td>
#> <td>the largest companies listed in Toronto, Canada</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>Bovespa</td>
#> <td>the most traded companies listed in São Paulo, Brazil, with their dividends reinvested</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>IPC Mexico</td>
#> <td>about 35 of the most traded companies listed in Mexico City</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>STOXX Europe 600</td>
#> <td>600 large, mid-sized and small companies of 17 European countries, in and outside the euro area</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>Euro Stoxx 50</td>
#> <td>50 large companies of the euro area</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>FTSE 100</td>
#> <td>the 100 largest companies listed in London</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>FTSE 250</td>
#> <td>the 250 next largest companies listed in London, after those of the FTSE 100</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>FTSE All-Share</td>
#> <td>nearly the whole main market of London: the companies of the FTSE 100 and the FTSE 250, and the smaller ones after them</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>DAX</td>
#> <td>the 40 largest German companies, with their dividends reinvested</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>MDAX</td>
#> <td>the 50 German companies that come after those of the DAX, with their dividends reinvested</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>SDAX</td>
#> <td>the 70 smaller German companies that come after those of the MDAX, with their dividends reinvested</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>TecDAX</td>
#> <td>the 30 largest German technology companies, with their dividends reinvested</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>CAC 40</td>
#> <td>40 large French companies</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>IBEX 35</td>
#> <td>the 35 most traded Spanish companies</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>FTSE MIB</td>
#> <td>40 large Italian companies</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>SMI</td>
#> <td>the 20 largest Swiss companies, such as Nestlé, Novartis and Roche</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>Euronext 100</td>
#> <td>the 100 largest and most traded companies listed on the Euronext exchanges of Paris, Amsterdam, Brussels, Lisbon and others</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>Next 150</td>
#> <td>the 150 companies of the Euronext exchanges that come after those of the Euronext 100</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>BEL 20</td>
#> <td>the 20 largest companies listed in Brussels, Belgium</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>AEX</td>
#> <td>the 25 most traded companies listed in Amsterdam, the Netherlands, such as ASML and Shell</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>ATX</td>
#> <td>the 20 largest companies listed in Vienna, Austria</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>ISEQ All Share</td>
#> <td>all the Irish companies listed in Dublin, Ireland</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>PSI</td>
#> <td>the largest companies listed in Lisbon, Portugal</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>OMX Stockholm 30</td>
#> <td>the 30 most traded companies listed in Stockholm, Sweden</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>OMX Copenhagen 25</td>
#> <td>the 25 most traded companies listed in Copenhagen, Denmark, such as Novo Nordisk</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>OMX Helsinki 25</td>
#> <td>the 25 most traded companies listed in Helsinki, Finland</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>OSEBX</td>
#> <td>the benchmark index of Oslo, Norway: a selection of its most traded companies, with their dividends reinvested</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>OMX Tallinn</td>
#> <td>all the companies of the main list of Tallinn, Estonia, with their dividends reinvested</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>OMX Riga</td>
#> <td>all the companies of the main list of Riga, Latvia, with their dividends reinvested</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>OMX Vilnius</td>
#> <td>all the companies of the main list of Vilnius, Lithuania, with their dividends reinvested</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>Athens General</td>
#> <td>the largest companies listed on the Athens Exchange</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>BIST 100</td>
#> <td>the 100 largest companies listed in Istanbul, Turkey</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>FTSE/JSE Top 40</td>
#> <td>the 40 largest companies listed in Johannesburg, South Africa</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>Nikkei 225</td>
#> <td>225 large Japanese companies</td>
#> <td>share price</td>
#> </tr>
#> <tr>
#> <td>Shanghai Composite</td>
#> <td>all the companies listed in Shanghai, China</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>Shenzhen Component</td>
#> <td>the largest and most traded companies listed in Shenzhen, China's second exchange</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>Hang Seng</td>
#> <td>the largest companies listed in Hong Kong</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>Hang Seng China Enterprises</td>
#> <td>the largest companies of mainland China listed in Hong Kong</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>KOSPI</td>
#> <td>all the companies of the main market of South Korea, such as Samsung</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>KOSDAQ</td>
#> <td>all the companies of KOSDAQ, South Korea's market of smaller and younger companies, many of them in technology and biotechnology</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>Taiwan Weighted</td>
#> <td>all the companies listed on the Taiwan Stock Exchange, led by TSMC</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>Sensex</td>
#> <td>30 large companies listed in Mumbai, India</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>Straits Times</td>
#> <td>the 30 largest companies listed in Singapore</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>ASX 200</td>
#> <td>the 200 largest companies listed in Sydney, Australia</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>All Ordinaries</td>
#> <td>the 500 largest companies listed in Sydney, Australia</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>NZX 50</td>
#> <td>the 50 largest companies listed in New Zealand, with their dividends reinvested</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>IDX Composite</td>
#> <td>all the companies listed on the Indonesia Stock Exchange, in Jakarta</td>
#> <td>market value</td>
#> </tr>
#> <tr>
#> <td>FTSE Bursa Malaysia KLCI</td>
#> <td>the 30 largest companies listed in Kuala Lumpur, Malaysia</td>
#> <td>market value</td>
#> </tr>
#> </tbody>
#> </table>
#> <p>A few of them are not like the rest. The <strong>DAX</strong> and the other German indices, <strong>MDAX</strong>, <strong>SDAX</strong> and <strong>TecDAX</strong>, the <strong>Bovespa</strong>, the <strong>NZX 50</strong>, the <strong>OSEBX</strong> and the three Baltic indices, <strong>OMX Tallinn</strong>, <strong>OMX Riga</strong> and <strong>OMX Vilnius</strong>, are performance, or total return, indices: the dividends of their companies are added to them, while the others leave them out, so they rise faster than an index of the same shares would, by about the dividend yield of their companies, a few percent a year. The Performance and Compare tabs mark them (TR), as they have that head start on the others. The <strong>VIX</strong> is not a basket of shares but a measure of fear, in percent a year: it jumps when stocks fall sharply and sinks in calm markets, so its &quot;falls&quot; and &quot;returns&quot; mean something else than those of a stock index. The <strong>Bovespa</strong> starts in 1995 here: before the real, Brazil's currency since July 1994, inflation ran at thousands of percent a year, and the index rose as fast in the money of the time, which would swamp every return, seasonality and volatility of its history.</p>
#> <p>Each index is in the money of its shares (US, Canadian, Australian, New Zealand, Hong Kong, Singapore and Taiwan dollars, euros, pounds, Swiss francs, Swedish kronor, Danish and Norwegian kroner, Turkish lira, Mexican pesos, reais, rand, yen, yuan, won, rupees, rupiah or ringgit), so comparing indices of different currencies mixes in the moves of the currencies, and an index of a country with high inflation rises partly because its money loses value: the BIST 100 rose from about 20 points in 1998 to thousands, while the lira lost most of its value. The Performance and Compare tabs can convert the indices to US dollars or euros instead, at the exchange rate of each day:</p>
#> <pre><code>price in dollars(t) = price(t) / units of its money a dollar buys(t)
#> price in euros(t)   = price in dollars(t) × euros a dollar buys(t)
#> </code></pre>
#> <p>The exchange rates are those of Yahoo Finance against the US dollar. They start between 1996 (the yen) and 2006 (the Australian dollar), most of them in 2003, so an index in another currency starts there at the earliest. A day without a rate of its own, a holiday of the currency markets or a day Yahoo Finance lacks, takes the last rate of the week before it, and a day without one has no price in the other currency. Yahoo Finance lacks the rates of most of August 2008, and of over a year between 2004 and 2006 for the real and the Taiwan dollar, so the lines of those indices cross the gaps in a straight line. The rates are not taken at the close of each exchange, so the change of a single day mixes in a few hours of the moves of the currency, which matters little over weeks and months. Yahoo Finance's rates have errors on a few days, some of them wild, such as a Taiwan dollar worth 16 times as much for a day in 2011, so the rates of weekends, when the currency markets are closed, are left out, and so is a rate more than 15% away from the median of the 21 trading days around it, or then more than 8% away from that of the 7 days around it. A real jump, such as the Swiss franc's when its cap on the euro ended in January 2015, takes the median with it and stays; a wild real day, such as some of the lira's in its crashes of 2018 and 2021, can be left out too, and the rate of the day before stands in for it. The VIX, which is not in the money of any shares, is never converted.</p>
#> <h3 id="about-overview">Overview</h3>
#> <p>Where every index stands, in one table, grouped by region.</p>
#> <p><strong>The exchanges.</strong> The labels at the top, from west to east, say which exchanges are open, with a green dot, at lunch, with an amber one (Jakarta, Kuala Lumpur, Shanghai, Shenzhen, Hong Kong and Tokyo pause at midday), or closed, with a gray one. Hover over a label for its local time, when that changes and its indices; the Euro Stoxx 50 and the STOXX Europe 600, made of shares of many countries, go with Frankfurt, the Euronext 100, made of shares of several Euronext exchanges, with Paris, and the exchanges of Tallinn, Riga and Vilnius, which trade as one market, share the label Baltics. The table of the exchanges at the bottom of the page, which the link after the labels leads to, has all of it: the indices, the local time, the state now, the next opening or closing, the regular hours and the time zone of each exchange. Mexico City and São Paulo keep in step with New York: while the US is on daylight saving time, Mexico City trades from 07:30 to 14:00 instead of 08:30 to 15:00, and São Paulo closes at 17:00 instead of 18:00. The regular weekday sessions are all the app knows: on a holiday an exchange shows as open, the longer Friday lunch of Jakarta is not known, and the indices are computed on their own schedules, the VIX for example also outside the hours of New York. While an exchange is open, its index shows the close of the day before. Yahoo Finance keeps the indices of Copenhagen and the Baltics on the hours of New York, so their close of the day shows only once New York has closed too.</p>
#> <p><strong>The table.</strong> The line above it gives the day most indices last closed on, and the indices whose last close is of another day: the exchanges of Asia-Pacific close hours before those of Europe and the Americas, a holiday on one exchange leaves its last close a day behind the others, and a special session can put one a day ahead, even on a weekend, such as the hour of trading of Mumbai on the evening of Diwali.</p>
#> <table>
#> <thead>
#> <tr>
#> <th>Column</th>
#> <th>What it is</th>
#> </tr>
#> </thead>
#> <tbody>
#> <tr>
#> <td><code>Index</code></td>
#> <td>The name of the index, as in the pickers of the other tabs</td>
#> </tr>
#> <tr>
#> <td><code>Region</code></td>
#> <td>US, Americas (the rest of them), Europe, Africa or Asia-Pacific</td>
#> </tr>
#> <tr>
#> <td><code>Close</code></td>
#> <td>The last close, in points</td>
#> </tr>
#> <tr>
#> <td><code>Last year</code></td>
#> <td>The closes of the last 365 days as a small line, green when the year ended higher than it began and red when lower; each line has its own scale, from its lowest to its highest close</td>
#> </tr>
#> <tr>
#> <td><code>Date</code></td>
#> <td>The day of that close, on the calendar of the exchange</td>
#> </tr>
#> <tr>
#> <td><code>Day</code></td>
#> <td>The change from the close before, in percent</td>
#> </tr>
#> <tr>
#> <td><code>Year to date</code></td>
#> <td>The change since the last close of last year</td>
#> </tr>
#> <tr>
#> <td><code>1 year</code></td>
#> <td>The change since the last close a year or more ago</td>
#> </tr>
#> <tr>
#> <td><code>Streak</code></td>
#> <td>How many trading days in a row, up to the last close, the index rose (<em>3 up</em>) or fell (<em>2 down</em>); a close equal to the one before ends a run, and shows as <em>flat</em></td>
#> </tr>
#> <tr>
#> <td><code>From 200-day average</code></td>
#> <td>How far the last close is above or below its 200-day average, the slow line of the Timeseries tab: above it, the index trades above its trend of the last ten months or so. Empty for an index with fewer than 200 closes</td>
#> </tr>
#> <tr>
#> <td><code>From 52-week low</code></td>
#> <td>How far the last close is above the lowest close of the last 52 weeks, the closes after the day a year before</td>
#> </tr>
#> <tr>
#> <td><code>From 52-week high</code></td>
#> <td>How far it is below the highest close of those 52 weeks: 0% on a new high of the year</td>
#> </tr>
#> <tr>
#> <td><code>From high</code></td>
#> <td>How far the last close is below the highest close in the history, the drawdown of the Timeseries tab</td>
#> </tr>
#> <tr>
#> <td><code>High</code></td>
#> <td>That highest close</td>
#> </tr>
#> <tr>
#> <td><code>High on</code></td>
#> <td>Its day</td>
#> </tr>
#> <tr>
#> <td><code>Currency</code></td>
#> <td>The money of the shares in the index; none for the VIX</td>
#> </tr>
#> <tr>
#> <td><code>Since</code></td>
#> <td>The first day of the history</td>
#> </tr>
#> </tbody>
#> </table>
#> <p>The changes are shaded red for falls and green for rises, the streak red for falls and green for rises, the distance from the average red below it and green above it, the distance from the 52-week low green, and the distances from the highs red. Each column has a scale of its own, from no color near zero to the deepest shade at its largest value, as a day's moves are much smaller than a year's.</p>
#> <p>The CSV button downloads the table with the changes over a week and 1, 3, 6 and 9 months too, and the 200-day average and the 52-week low and high themselves.</p>
#> <h3 id="about-performance">Performance</h3>
#> <p>How the indices compare, in one chart: the change of each over the period picked above it, the best at the top, green for rises and red for falls. The periods are the day (since the close before), a week, a month, 3, 6 or 9 months (since the last close that long before or earlier: for 3 months, from 6 November, the last close on or before 6 August, and from 31 May, as February has no 31st, the last close on or before the last day of February), this year (since the last close of last year) or a year (since the last close a year or more ago). Each index counts from its own last close, so after a holiday on one exchange its day can be a day older than the others'. An index whose history is shorter than the period is left out, and so is the VIX: it measures fear rather than the value of shares, and its swings of tens of percent would squeeze the others into slivers. Each change is in the money of its index, unless the picker after the periods converts them all to US dollars or euros (see <a href="#about-indices">The indices</a>): in dollars, the BIST 100 loses what the lira lost against the dollar. The performance indices, marked (TR), include their dividends, which the others leave out, so over a year they have a head start of a few percent. The CSV button downloads the changes of the chart, best first, with the region, currency, type (total return or price), date and close of each index.</p>
#> <h3 id="about-timeseries">Timeseries</h3>
#> <p>The daily prices of one index over its whole history, up to the last day that has ended. Pick the index in the box above the chart; the Returns calendar, Seasonality, Volatility and Drawdowns tabs use the index picked here.</p>
#> <p><strong>Candles.</strong> One per trading day. The body spans the open and the close, and the thin lines reach the day's high and low. A green candle closed above its open, a red one below it. Hover over a day for its four prices. For their first years, Yahoo Finance has only the close of some indices (the S&amp;P 500 until 1962, the Nasdaq Composite until 1984, the Nikkei 225 until 1988, the Straits Times until 1992, the IDX Composite until 1995, the NYSE Composite until 2003), so their candles are flat lines there.</p>
#> <p><strong>close</strong> (the orange line) is the last level of each day. Every calculation in the app starts from it.</p>
#> <p><strong>50-day and 200-day average</strong> are simple moving averages of the close:</p>
#> <pre><code>average(t) = (close(t) + close(t−1) + … + close(t−n+1)) / n        n = 50 or 200
#> </code></pre>
#> <p>Each day's value is the mean of the last n closes, that day included, so the first n − 1 days have none. The days are trading days, so 200 days are about ten months. The averages smooth out the daily swings: an index above its average trades above its recent trend. Traders call the 50-day average crossing above the 200-day one a <em>golden cross</em>, and crossing below it a <em>death cross</em>. Both lag the index by design, the 200-day average more.</p>
#> <p><strong>Volume</strong> is the number of shares traded in the stocks of the index that day, as Yahoo Finance reports it. It is missing, and shows as 0, for the early years of most indices, and the VIX, which is not traded itself, has none, so its chart has no volume panel.</p>
#> <p><strong>From high</strong>, the drawdown, is how far each close is below the highest close up to that day:</p>
#> <pre><code>from high(t) = (close(t) / highest close up to t − 1) × 100
#> </code></pre>
#> <p>It is 0% on a day that closes at a new high, and −50% at half of it. The high is taken over the whole history, so zooming in does not change it. A fall needs a larger rise to recover: from −50% the index has to double (+100%), from −80% rise fivefold (+400%), from −90% tenfold (+900%):</p>
#> <pre><code>rise needed = (100 / (100 + from high) − 1) × 100
#> </code></pre>
#> <p><strong>Indicators.</strong> Two boxes above the chart add two common tools of chart readers. Like the averages, they describe the past and do not predict.</p>
#> <p><em>Bollinger bands</em>, John Bollinger's, are a gray band around the 20-day average (the dotted line), two standard deviations of the last 20 closes above and below it:</p>
#> <pre><code>middle(t) = average of the last 20 closes
#> upper(t) = middle(t) + 2 × sd(last 20 closes)        lower(t) = middle(t) − 2 × sd(last 20 closes)
#> </code></pre>
#> <p>The standard deviation divides by 20, not 19, as Bollinger defined it. The band widens when the index swings and narrows when it is calm; a long narrow stretch, the <em>squeeze</em>, often comes before a larger move, in either direction. A close outside the band is far from its recent level: with normally distributed closes about 1 in 20 would be, but the closes follow trends, so in a strong rise the index can ride along the upper band for weeks.</p>
#> <p><em>RSI</em>, J. Welles Wilder's relative strength index of 1978, is a panel under the prices, from 0 to 100, of the 14-day balance of rises and falls:</p>
#> <pre><code>RSI(t) = 100 − 100 / (1 + average rise(t) / average fall(t))
#> average rise(t) = (13 × average rise(t−1) + rise(t)) / 14
#> </code></pre>
#> <p>A day's rise is its gain from the close before, or 0 on a fall, and its fall the loss, or 0 on a rise. The first averages are the means of the first 14 days; after that each day counts for 1/14, as Wilder smoothed them. The RSI is 100 when the index only rose, 0 when it only fell, and 50 when the rises and falls balance. Traders read above 70, the upper dashed line, as <em>overbought</em>, a run up that may pause, and below 30 as <em>oversold</em>; in a strong trend it can stay beyond either for long. Its axis always runs from 0 to 100.</p>
#> <p><strong>Zoom</strong> with the buttons above the chart, from <em>7d</em> (7 days) to <em>all</em>, or the slider under it; the averages and the drawdown always use the whole history. The buttons count back from the right edge of the chart as it is, so after dragging the slider, <em>7d</em> shows the week before the new edge, and <em>all</em> brings back the whole history. Each vertical axis follows the days in view, from their lowest to their highest value, so the candles of a week fill the chart and their lows and highs can be compared; the volume and the drawdown keep 0 in view, and the RSI its axis from 0 to 100. Click a legend entry to hide or show its line.</p>
#> <p><strong>Linear and Log</strong> switch the axis of the prices (see <a href="#about-scales">Linear and log scales</a>). Over the whole history the log axis is the fairer view: on the linear one the S&amp;P 500 of the 1950s, between 17 and 60 points, lies flat next to today's thousands, while on the log axis a 10% move is equally tall in any decade.</p>
#> <h3 id="about-compare">Compare</h3>
#> <p>Up to 10 indices on one chart, each starting at 100, so that indices at very different levels can be compared:</p>
#> <pre><code>index(t) = 100 × close(t) / close(t₀)
#> </code></pre>
#> <p>t₀ is the first day, on or after the start date, on which every selected index has a price; an index whose history starts after the start date moves t₀ to its first day. The chart title shows t₀. The exchanges have holidays of their own, so on some days a line has no new point.</p>
#> <p>The result has no unit: it is the close as a percentage of the close on t₀. Read it as what 100 put into the index at the close of t₀ would be worth, before fees and, except for the performance indices, marked (TR) (see <a href="#about-indices">The indices</a>), without the dividends: 150 means +50% since t₀, 80 means −20%, and 1,000 means ten times as much. The ratio of two lines compares two indices: when A is at 300 and B at 150, A has done twice as well as B since t₀. Each index is in its own currency, unless the currency picker converts them all to US dollars or euros (see <a href="#about-indices">The indices</a>). The exchange rates start between 1996 and 2006, so in another currency t₀ is no earlier than the first rate of every index picked, and a line above the chart says so when that moves t₀ later.</p>
#> <p><strong>Relative to.</strong> Pick one of the selected indices as the base, and the chart shows the others relative to it, their relative strength: the ratio of the two lines, so 100 on t₀ again:</p>
#> <pre><code>relative(t) = 100 × index(t) / index of the base(t)
#> </code></pre>
#> <p>A line that rises did better than the base over that stretch, one that falls did worse, and 120 means 20% better since t₀: the Nasdaq-100 against the S&amp;P 500 shows when technology led the market, the Russell 2000 against the S&amp;P 500 when small companies did, and the Euro Stoxx 50 against the S&amp;P 500 when Europe did. The dashed line at 100 is where an index did as well as the base. On a day the base's exchange is closed, its last close before stands in. The ratio of two indices is in no currency, as long as both are in the same one; picked in US dollars or euros, it includes the moves of their currencies. The CSV file then holds the base and the relative line of each index next to its normalized close.</p>
#> <p>The average growth per year (the compound annual growth rate) after d calendar days is</p>
#> <pre><code>growth per year = ((index(t) / 100) ^ (365 / d) − 1) × 100
#> </code></pre>
#> <p>For example, 400 after two years (730 days) is +100% a year, as 4 ^ (365 / 730) = 2: the money doubled twice.</p>
#> <h3 id="about-scales">Linear and log scales</h3>
#> <p>The Linear and Log buttons above the Compare chart change how the vertical axis is drawn, not the data.</p>
#> <ul>
#> <li><strong>Linear</strong>: equal distances on the axis are equal differences. 100 → 200 is as tall as 1,000 → 1,100, a rise of 100 points either way, although the first doubled the money and the second added 10%.</li>
#> <li><strong>Log</strong> (logarithmic): equal distances are equal ratios, because each value sits at the height of its logarithm, log₁₀(index). 100 → 200 is as tall as 1,000 → 2,000, as both doubled, and 100 → 1,000 as tall as 1,000 → 10,000. Between powers of ten, plotly may label the gridlines with their first digit only: 2 and 5 after 100 stand for 200 and 500.</li>
#> </ul>
#> 
#>     <div class="plotly html-widget html-widget-output shiny-report-size shiny-report-theme html-fill-item" id="about-example" style="width:100%;height:340px;"></div>
#>     <p>Two made-up indices on both axes: one doubles every year, the other grows by 25% a year. On the linear axis the slower one looks flat, and the faster one seems to take off only at the end, although both grow at a steady rate. On the log axis both are straight lines, and the steeper line is the faster growth.</p>
#> <p>A log axis helps when:</p>
#> <ul>
#> <li><strong>the moves are large</strong>: over long periods, or for indices that rose tenfold next to indices that rose by half. On a linear axis the largest line squeezes the others into a flat band at the bottom.</li>
#> <li><strong>percentages matter more than points</strong>: a 50% fall is equally tall at any level, so crashes that started from different heights can be compared.</li>
#> <li><strong>you judge the trend</strong>: a steady growth rate is a straight line, and its slope is the rate. A line that curves upward grows faster and faster; one that bends down is slowing.</li>
#> <li><strong>you compare indices</strong>: the vertical gap between two lines is the ratio of their values, so lines that run parallel performed the same over that stretch, however far apart they are.</li>
#> </ul>
#> <p>A log axis cannot show 0 or negative values, which the lines never reach. A linear axis is the better choice for short periods and small moves, within about ±20% of 100, where the two look almost the same, and when you want the gain in points: on the Compare chart, points are the gain on 100 put in.</p>
#> <h3 id="about-calendar">Returns calendar</h3>
#> <p>The monthly returns of the index picked in the Timeseries tab, a row per year and a column per month:</p>
#> <pre><code>return(month) = (last close of the month / last close of the month before − 1) × 100
#> </code></pre>
#> <p>The last close of a month is that of its last trading day. The index's first month has no month before it and stays empty, as do the months to come. The current month is the return so far, up to the latest close, and changes until the month ends.</p>
#> <p>Returns compound; they do not add up. A year's return is</p>
#> <pre><code>return(year) = ((1 + r₁ / 100) × (1 + r₂ / 100) × … × (1 + r₁₂ / 100) − 1) × 100
#> </code></pre>
#> <p>so +50% in one month and −50% in the next leave −25%, not 0.</p>
#> <p>The colors are red for losses and green for gains, symmetric around 0, and reach their deepest at the 95th percentile of the index's monthly returns in absolute value. They are scaled to the index's own swings, so the same shade means a bigger move for a volatile index than for a calm one. Reading down a column compares the same month across years; whether a pattern there is more than chance, the Seasonality tab tests.</p>
#> <h3 id="about-seasonality">Seasonality</h3>
#> <p>Do some days, weeks, months or years bring better returns than others? The tab answers for the index picked in the Timeseries tab, for the returns picked above the cards:</p>
#> <table>
#> <thead>
#> <tr>
#> <th>Returns of</th>
#> <th>Grouped by</th>
#> </tr>
#> </thead>
#> <tbody>
#> <tr>
#> <td>days</td>
#> <td>the day of the week, Monday to Friday</td>
#> </tr>
#> <tr>
#> <td>weeks</td>
#> <td>the week of the year, Monday to Sunday, numbered as in ISO 8601: week 1 holds the first Thursday of the year, so the first days of January can belong to week 52 or 53 of the year before, and only some years have a week 53</td>
#> </tr>
#> <tr>
#> <td>months</td>
#> <td>the month</td>
#> </tr>
#> <tr>
#> <td>years</td>
#> <td>the year of the 4-year US presidential cycle</td>
#> </tr>
#> </tbody>
#> </table>
#> <p>Or a calendar effect, its returns against the rest, in two groups:</p>
#> <table>
#> <thead>
#> <tr>
#> <th>Effect</th>
#> <th>The returns</th>
#> <th>In the effect</th>
#> </tr>
#> </thead>
#> <tbody>
#> <tr>
#> <td>days, turn of the month</td>
#> <td>of the days</td>
#> <td>the last trading day of a month and the first 3 of the next, when salaries and pension contributions tend to be invested, as Lakonishok and Smidt found in 90 years of the Dow Jones</td>
#> </tr>
#> <tr>
#> <td>days, before a holiday</td>
#> <td>of the days</td>
#> <td>the trading day before the exchange stays shut on a weekday, such as the day before Good Friday or Christmas, for at most 5 calendar days; a longer closure is a gap in the data or a crisis</td>
#> </tr>
#> <tr>
#> <td>days, Santa rally</td>
#> <td>of the days</td>
#> <td>the last 5 trading days of December and the first 2 of January, as Yale Hirsch defined it in the <em>Stock Trader's Almanac</em> in 1972</td>
#> </tr>
#> <tr>
#> <td>half-years, Sell in May</td>
#> <td>of the halves of the year</td>
#> <td>&quot;Sell in May and go away&quot;: May to October, from the last close of April to that of October, against November to April, from there to the last close of the next April</td>
#> </tr>
#> </tbody>
#> </table>
#> <p>The days of each effect are the trading days of the index itself, so each exchange's own holidays count. The first and the last month of the history, which may be cut short, are left out of the turn of the month and the Santa rally, as the place of a day in its month is not known, and the last day out of the days before a holiday, as the next trading day is not known. The turn of the month and the Santa rally compare a few days with many, so their cards and table give the mean of a day, not of the whole stretch: four days of +0.1% are about +0.4% over the turn of a month.</p>
#> <p>Each return covers a whole period, from the last close of the period before to the last close of the period:</p>
#> <pre><code>return(period) = (last close of the period / last close of the period before − 1) × 100
#> </code></pre>
#> <p>The markets close at weekends and on holidays, so a day's return runs from the close of the trading day before: a Monday's return is the move from Friday's close, the weekend included, and the day after a holiday covers the holiday too. A day more than 4 calendar days after the trading day before, which only a gap in the data or a long closure leaves, is left out. The monthly returns are those of the Returns calendar. Only complete periods count: a period has ended when the history goes on after it, or when its last close is on its last weekday, and the period before must be the one just before it. So the index's first period, which has none before it, and the current one, which has not ended, are left out.</p>
#> <p><strong>The presidential cycle.</strong> US presidential elections come every four years, in years divisible by 4, and many investors see a 4-year cycle in the market around them: weak in the first two years of a presidency, strong in the year before the next election. The tab puts each year in it: <em>Post-election</em> (2017, 2021, 2025), <em>Midterm</em>, the year of the elections to Congress (2018, 2022, 2026), <em>Pre-election</em> (2019, 2023, 2027) and <em>Election year</em> (2016, 2020, 2024). The cycle is American, but as the other markets tend to follow Wall Street, it is applied to every index. Only the S&amp;P 500 goes back far enough for about 24 returns per year of the cycle; for the indices that start in the 1990s or later, each year of the cycle has a handful, too few for firm conclusions.</p>
#> <p><strong>Best and worst.</strong> The first card names the groups with the highest and lowest mean return, with their median and how often they rose. The mean is the average return, and one huge month can carry it, as a crash or a rebound does; the median, the middle return, is the typical one. When the two disagree, the median is the safer guide. Groups with fewer than half the returns of the others, such as week 53, are left out of the best and the worst, as a group of one or two returns ranks by luck. A calendar effect instead compares its two groups, however few the days of the effect, and the card ends with how the effect is defined. The last point gives the same numbers for all the returns together, to compare each group with.</p>
#> <p><strong>Chance.</strong> Any history has a best and a worst group, so the second card asks whether the differences are larger than chance would give. The Kruskal-Wallis test compares the ranks of the returns of the groups rather than their values, so a few extreme returns do not decide it. Its p-value is the probability of differences at least as large as these in a history in which the group made no difference: below 0.05 they are unlikely to be chance alone, above it they could well be. A p-value says nothing about the size of a difference, nor whether it will last: the &quot;weekend effect&quot;, Mondays weaker than the other days, was strong in the S&amp;P 500 for decades and has faded since it became widely known. The test takes the returns as independent, which market returns are only roughly, as calm and wild stretches come in runs, and the more groups there are, the more one of them stands out by luck: with 52 weeks to choose from, the best week of an index's history usually looks remarkable. A calendar effect has only two groups, but it got its name because traders saw it in past prices, so the same prices tend to confirm it; the test is then the same as the Wilcoxon rank-sum test.</p>
#> <p><strong>The chart.</strong> At the top, the mean return of each group as a bar, green for gains and red for losses, with the median as a diamond. At the bottom, the share of the group's returns that were gains, with a dashed line at 50%. Hover over a bar for all the numbers of its group.</p>
#> <p><strong>The table</strong> lists the groups in their natural order: the returns counted, the mean and the median, the share up, and the best and the worst return. The mean and the median are shaded red below 0 and green above it, and the share up red below 50% and green above it, more strongly the further they are from the middle. The CSV button downloads it, unrounded.</p>
#> <h3 id="about-volatility">Volatility</h3>
#> <p>Is the index's recent volatility normal, and what may the next days bring? The tab answers for the index picked in the Timeseries tab, in words in three cards and in a chart. Everything starts from the daily log returns,</p>
#> <pre><code>r(t) = log(close(t) / close(t−1))
#> </code></pre>
#> <p>from the close of one trading day to the next, which add up over days; the percentages shown are converted back, (e^r − 1) × 100. All the windows count trading days, about 21 a month and 252 a year. An index needs more than a year of history for the tab.</p>
#> <p><strong>The windows.</strong> The first card looks at the last month (21 trading days) and the second at the move of the last 2 trading days, unless other windows are picked above the cards: <em>Volatility over</em> 1 week (5 trading days), 2 weeks (10), 1 month (21), 2 months (42) or 3 months (63), and <em>Recent move</em> over 1, 2 or 3 trading days or a week (5). The text below uses the defaults. Each window is compared with every past window of the same length, so the verdicts stay fair at any length, but a short window is noisier: the volatility of a week has about twice the random error of that of a month, so its level jumps around more, while 3 months are steadier and slower to react.</p>
#> <p><strong>The last month.</strong> The volatility is the standard deviation of the 21 daily returns, annualized with the 252 trading days of a year:</p>
#> <pre><code>volatility = sd(r over 21 days) × √252 × 100        in % a year
#> </code></pre>
#> <p>The card compares it with the year before the month, and with every 21-day period in the index's history: its percentile among them gives the level, <em>normal</em> below the 60th, <em>elevated</em> to the 85th, <em>high</em> to the 95th and <em>extreme</em> above. Two tests ask whether the month varied more than the year before: the F test of their variances, which a few extreme days can sway, and the Fligner-Killeen test, which they cannot. When only the F test finds a difference (p &lt; 0.05), a few large days made the month look rough, not the month as a whole. The largest day is measured in standard deviations of the year before it, and the card says how often days moved that many of their own year's standard deviations in the index's history. Last, the return of the month is placed among all 21-day returns.</p>
#> <p><strong>The last 2 trading days.</strong> Three measures of how rare the move of the last two days is:</p>
#> <ol>
#> <li><strong>History</strong>: the share of all 2-day moves in the index's history that were as large in the same direction, as times a year.</li>
#> <li><strong>Against the year before</strong>: the move in standard deviations of the year before it, z = (r₁ + r₂) / (sd × √2), and how often 2-day moves reached as many standard deviations of their own year. Over n days, the sum of the n returns is divided by sd × √n.</li>
#> <li><strong>GARCH</strong>: a model of how volatility clusters, the most used in finance. Each day's variance is expected from the day before:</li>
#> </ol>
#> <pre><code>σ²(t) = ω + α × e(t−1)² + β × σ²(t−1)        e = r − μ
#> </code></pre>
#> <p>so a large move raises the volatility the model expects for the next days, which then fades at the rate β. The daily moves e / σ follow a Student-t distribution, whose fat tails allow more extreme days than the normal distribution. The model is fitted by maximum likelihood to the 4 years before the two days, so it judges them against the volatility it expected without having seen them. The probability of a move at least as large, p, gives <em>about 1 in 1/p trading days</em>. The verdict follows it: <em>normal</em> for about once a month or more often (under 21 trading days), <em>unusual</em> for less than monthly but more than once a year (under 252), <em>rare</em> for once in 1 to 10 years, and <em>very rare</em> beyond. The card also judges the most extreme of the two days alone, as a large move can hide in a 2-day total when the other day went the opposite way. An index with less than 500 trading days before the two days has no model, and the verdict comes from the second measure.</p>
#> <p><strong>Volume.</strong> The last point of the card compares each day's volume, the shares traded, with the median volume of the 21 trading days before it, whatever window is picked:</p>
#> <pre><code>volume ratio(t) = volume(t) / median(volume(t−21), …, volume(t−1))
#> </code></pre>
#> <p>2 is twice the usual volume of the time and 0.5 half of it. The median keeps a single busy day from raising the bar, and the ratio follows the index's volume as it grows over the years. How unusual a ratio is comes from the index's history: the share of days whose own ratio was at least as high, or as low for a quiet day, with the same words and thresholds as for the moves. A large move on unusually high volume had many traders behind it; on normal or low volume it happened in a thinner market. Days without volume, which the early years of most indices and the whole history of the VIX have, are left out.</p>
#> <p>The history measures say how large a move is; the standard deviations and the model say how large it is given the volatility of the time, as a 2% day is a shock in a calm market and routine in a rough one. The probabilities hold if the model holds: in crashes the tails are often fatter still, so <em>1 in N days</em> tends to overstate how rare a move is.</p>
#> <p><strong>The next days.</strong> The third card looks ahead with the same model, its variance brought up to the last day. The variance of the next day follows from the last day, and later days fall back toward the model's long-run level at the rate α + β a day:</p>
#> <pre><code>σ²(T+1) = ω + α × e(T)² + β × σ²(T)
#> σ²(T+h) = σ²∞ + (α + β)^(h−1) × (σ²(T+1) − σ²∞)        σ²∞ = ω / (1 − α − β)
#> </code></pre>
#> <p>The half-life, log(0.5) / log(α + β), is the number of trading days the volatility takes to get halfway back to that level. The card compares the next day's volatility with it rather than with the volatility of the first card: with fat tails, the model's standard deviation counts the rare extreme days, which a calm month may not have had, so it runs higher than the volatility measured over a month.</p>
#> <p>The forecast covers the next 5 trading days, the weekdays after the last close; holidays are not known, so one of them can fall on a holiday. The range of the next day comes straight from the model's Student-t distribution. The ranges of the next 5 days come from 50,000 simulated paths of the model, in which a large day raises the volatility of the days after it; the paths start from a fixed seed, so the numbers do not change when the chart is drawn again. A 95% range leaves 2.5% of the outcomes below it and 2.5% above.</p>
#> <p>The value at risk (VaR) is the loss exceeded on the worst 5% of days, and the expected shortfall (ES) the average loss on those days. The card gives both for the next day, from the model, and for the last 252 trading days, from the daily returns themselves:</p>
#> <pre><code>VaR = −(5th percentile of the daily returns)        ES = −(average of the returns below it)
#> </code></pre>
#> <p>Losses are falls of the index in percent. The 95% range and the 95% VaR differ: the range leaves out 2.5% on each side, the VaR 5% on the downside alone, so the VaR is the smaller loss. The last point checks the model's VaR against the last 252 trading days with the Kupiec test: a well-calibrated VaR is exceeded on about 5% of the days, some 13 a year, and a p-value below 0.05 means it was exceeded more often, so the model understates the risk, or less often, so it overstates it. The forecast assumes that the model holds. It cannot foresee news: its ranges say how far the index usually moves at this level of volatility, not where it will go.</p>
#> <p><strong>The chart.</strong> At the top, the volatility of the window over the whole history, with its median and 95th percentile. In the middle, each of the last 63 trading days in the standard deviations the model expected, with dashed lines at ±2 and dotted ones at ±4. At the bottom, the last 21 closes and the forecast of the next 5 trading days: the median close, the middle half of the outcomes (50%) and the 95% range; hover over the median for a day's ranges. The CSV button downloads the data day by day: the daily return, the volume and its ratio, the volatility of the window, the standard deviation and value at risk the model expected, and the forecast of the days ahead.</p>
#> <h3 id="about-drawdowns">Drawdowns</h3>
#> <p>How far is the index below its all-time high, and how long did its earlier falls take to recover? The tab answers for the index picked in the Timeseries tab, in two cards, a chart and a table. It splits the history into <strong>falls</strong>: a fall starts on the last close at an all-time high, the <em>peak</em>, goes down to its lowest close, the <em>trough</em>, and ends on the first close back at or above the peak. The depth of a fall is</p>
#> <pre><code>fall = (trough / peak − 1) × 100
#> </code></pre>
#> <p>and its days are calendar days: from the peak to the trough, from the trough back to the high, and in all. The highs are those of the history Yahoo Finance has: the S&amp;P 500's goes back to 1927, so its deepest fall is the crash of 1929, which took the index until 1954 to recover, while the Dow Jones starts only in 1992 here.</p>
#> <p><strong>Now.</strong> How far the last close is below the all-time high, and the rise it needs to get back there (the formula of the Timeseries tab). The lowest close since the high gives the depth of the current fall so far, which ranks it among all the falls of the history, and the card lists the earlier falls that went at least as deep: how many days they took to get back to their high, from the peak and from the trough. Every earlier fall did get back, as only the last fall can still be open. The days of the earlier falls describe the past, not when the current one will end.</p>
#> <p><strong>The history.</strong> The falls of 10%, 20% (the default), 30%, 40% or 50% or more, as picked above the cards: how many there were, the deepest, the median fall with the median days to its trough and back to its high, the share of trading days that closed that far below the high, and the days that closed at a new all-time high.</p>
#> <p><strong>The chart.</strong> At the top, the close on a log scale, on which equal distances are equal percentages, with the all-time high so far as a dotted line. At the bottom, how far each close is below that high, with a dashed line at the depth picked. Each fall of that depth or more is shaded from its peak to its recovery, the current one in amber, and its trough carries its rank; hover over a trough for its dates.</p>
#> <p><strong>The table</strong> lists the falls, the deepest first, with the rank of the chart; the current fall is in bold and has no recovery yet. The CSV button downloads it, with the dates and levels unrounded.</p>
#> <h3 id="about-data">Data and updates</h3>
#> <ul>
#> <li>The daily prices come from Yahoo Finance, which offers them free and without a key, for personal use. It is not an official source: its data can have gaps and errors, and it can change how it serves them without notice, so a chart may at times fail to appear.</li>
#> <li>The dates are those of each exchange, and a day counts once its exchange has closed: while a market is open, its index shows the close of the day before.</li>
#> <li>An index's whole history is downloaded the first time it is picked and kept on the server. It is brought up to date when it is more than 60 minutes old: its last two weeks are downloaded again, which also picks up any correction of the last days.</li>
#> <li>Weekends and holidays have no prices. The holidays of each exchange are its own, which is why the indices of different regions have different numbers of trading days.</li>
#> </ul>
#> 
#>   </div>
#> </div>
```
