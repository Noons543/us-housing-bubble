# Why don't US house prices fall?

An R project on the US housing market from 2007 to 2026, because I was bored.

Mortgage rates have more than doubled since 2021 and buying a home is about as hard as in 2007. Still, prices have not crashed. I tested ten possible explanations with public data, compared the US with other countries, and looked at the San Francisco Bay Area in more detail.

**Short answer:** The bubble is not bursting, it is slowly losing air. Most owners have a job, a cheap old mortgage or none at all, and far less debt than their home is worth. They can wait, so price tags barely move while inflation reduces what homes are really worth.

**What I found:**

1. **The usual warning signs do not predict a crash on their own.** Household debt rose before 24 of 27 crashes, but also before 14 of 15 booms that did *not* end in one.
2. **It takes a combination.** Around 1990, a job crisis led to a crash only in states that had a big boom before. Around 2007, it hit almost every state.
3. **Inflation hides declines.** In the Bay Area, prices are down 4% since 2022 before inflation, but 17% after inflation.
4. **China's crash worked differently.** Its developers depended on a constant flow of money from new buyers.

*Data as of December 2026. The code comments and chart labels in the scripts are in German.*

## What happened to prices

![US house prices since 2007](bilder/1_house_prices.png)

Since January 2007, house prices are up 81% before inflation, but only about 10% after inflation. That small number hides a big fall and a big rise. After inflation, house prices:

1. **fell 34%** from January 2007 to February 2012, when the last bubble burst
2. **rose 74%** from February 2012 to May 2022
3. **slipped 4.4%** since May 2022, which is a slow decline and not a crash

**Wages ended up in almost the same place.** From early 2007 to the third quarter of 2026, the median full-time wage rose 80% before inflation and 10% after inflation. So compared with wages, homes cost about as much as in early 2007, close to the peak of the last bubble.

**What this means for the main question:** High prices alone do not cause a crash. Compared with wages, homes were about this expensive in early 2007 too, and then prices collapsed. This time they have not. What looks different is the owners, not the price: back then many had to sell, today hardly anyone does (see H5 below).

In November 2026, the median sale price fell 0.9% from a year earlier, the [first decline in more than three years](https://www.redfin.com/news/home-prices-sales-slip/) according to Redfin.

The small gap in the inflation-adjusted line is October 2025, for which no consumer price index is available.

## Buying is as hard as in 2007

![Mortgage payment relative to wages](bilder/2_affordability.png)

The chart compares the monthly payment on a newly bought home with the median full-time wage. From 2019 to 2026:

| | Before inflation | After inflation |
|---|---|---|
| Wages | +36% | +4% |
| House prices | +59% | +22% |
| Monthly payment on a new purchase | +115% | +65% |

So wages did not collapse. Prices and mortgage rates ran away from them. This pressure hits new buyers, not owners who locked in a low rate.

<p align="center"><img src="bilder/crying.gif" alt="Crying man" width="360"></p>

## The ten hypotheses

| | Hypothesis | Result | Main evidence |
|---|---|---|---|
| H1 | Older owners hold on to their homes and keep prices high | Not supported | People aged 55+ hold 62% of real estate wealth (2007: 48%). But states with more older owners have neither fewer new listings (r = -0.01) nor stronger price growth (r = -0.06). |
| H2 | Investors turn owners into renters | Not supported since 2019 | If this were true, renters would grow faster than owners. From 2019 to 2025 it was the other way round: owner households grew by 9% and renter households by 6%, so the share of renters fell from 35.4% to 34.7%. From 2007 to 2016 it did look like H2 ([details below](#are-owners-turning-into-renters)). |
| H3 | Investors trade homes among themselves and shrink supply | Not supported nationally | Owner households grew by 9% from 2019 to 2025, so investors did not keep homes away from owners on a national scale. Local effects are possible. |
| H4 | Owners stay because of their cheap old mortgage (lock-in) | Partly supported | States with more loans below 4% lost more new listings (r = -0.33). The link disappears once other factors are included. |
| H5 | There are hardly any forced sales | **Supported** | 1.8% of mortgages at banks are delinquent (2010: 11.5%). Only 0.3% of mortgages are larger than the home's value (early 2013: 11.3%). |
| H6 | Investors drive up rents | Not supported at state level | Investor share and rent growth are unrelated (r = 0.06). Population growth fits much better (r = 0.73). |
| H7 | Sellers withdraw their home instead of cutting the price | Partly supported | Both happen. In April 2026, 5.8% of listings were [taken off the market](https://www.redfin.com/news/delistings-relistings-april-2026/), tied for the highest share since March 2020. But 20.8% of listings had a [price cut in September 2026](https://www.prnewswire.com/news-releases/price-cuts-reach-yearly-high-as-inventory-nears-pre-pandemic-levels-realtorcom-september-housing-report-302893453.html) (2019: 17.4%, 2022: 20.2%). Sellers who cut their price lowered it by [7.3% on average](https://www.redfin.com/news/home-price-cuts-2026/) (February 2026). |
| H8 | Too few homes were built, so prices stay high | Partly supported | States that built less before 2020 had stronger price growth from 2023 to 2026 (r = -0.65 between construction and price growth), and the same pattern appears from 2007 to 2010 (r = -0.52). But states that built a lot also grew fast (r = 0.90 with population growth from 2014 to 2019), so I cannot separate the two effects. Only 1.2% of owner homes are empty and for sale (2008: 2.9%). |
| H9 | Homes are so expensive that prices have to fall | Not supported so far | Relative to wages, the monthly payment on a new purchase was about 6% higher in 2026 (yearly average) than in 2007. At the mid-December 2026 mortgage rate of 7.15% it is about 13% higher. After 2007, real prices fell 29% in five years. Since 2022 they have barely moved. High costs keep buyers away, but they do not force owners to sell. |
| H10 | Speculation drives prices | Partly supported | Flips made up [8.4% of sales in 2022](https://newslink.mba.org/servicing-newslink/2023/march/mba-servicing-newslink-tuesday-mar-28-2023/home-flipping-at-18-year-high-but-profits-drop-further/), about the same as [8.2% in 2005](https://www.npr.org/2018/04/17/601925433/a-decade-after-the-bubble-burst-house-flipping-is-on-the-rise). By [Q3 2026](https://www.attomdata.com/news/market-trends/flipping/q3-2026-home-flipping-report/) the share was 6.5% and the typical gross return only 15.8%. |

<p align="center"><img src="bilder/michael_jackson.gif" alt="Suspicious Michael Jackson" width="360"></p>

### Are owners turning into renters?

There have always been more owners than renters, so the totals say little about H2. What matters is which group grows faster:

| | Owner households | Renter households | Share of renters at the end |
|---|---|---|---|
| 2007 to 2016 | -0.4 million (-1%) | +8.0 million (+23%) | 36.6% (2007: 31.9%) |
| 2016 to 2019 | +3.9 million (+5%) | about 0 | 35.4% |
| 2019 to 2025 | +7.5 million (+9%) | +2.6 million (+6%) | 34.7% |

**After the last bubble burst, the US really did shift towards renting.** All the growth in households came from renters. But this was also the time of mass foreclosures, so the numbers do not show that investors were the cause.

**Since 2016, the shift has partly reversed.** Renters are still a larger share than in 2007, but that share has been falling. So H2 cannot explain why prices have stayed high since 2022. These are national totals, and single cities can look different.

## When does a job crisis become a price crash?

![Unemployment and house prices by state](bilder/3_unemployment_states.png)

From 2007 to 2012, prices fell most in the states where unemployment rose most (r = -0.78). Someone who loses their income may have to sell quickly. Someone who keeps it can wait for a better price.

### But job losses alone are not enough. California shows this well:

![California after three downturns](bilder/4_california.png)

Each line starts in the last year before unemployment rose sharply (1990, 2006 or 2019, yearly averages). The years after that are calendar years, not the length of the crisis. The number at each point is the unemployment rate in that year.

- **From 1990:** a long job crisis. Prices fell slowly, by about 12% in six years.
- **From 2006:** a long job crisis plus very high debt. Prices fell by about 40% in five years.
- **From 2019 (Covid):** unemployment jumped but recovered quickly. Aid payments, paused mortgages and low rates helped owners, and few homes were for sale. Prices rose by about 47% in six years.

These California figures are not adjusted for inflation.

The unemployment rate alone does not explain the price path:

- **From 1990:** unemployment was close to 10% after three years, but prices had only fallen about 5%.
- **From 2006:** prices had already fallen about 24% when unemployment was only 7%.
- **From 2019:** unemployment was 10% in the first year, and prices still rose by about 4% that year.

To test this for all states, I looked at every case since 1980 in which a state's unemployment rate rose by at least two percentage points within two years. A big boom means that prices had risen by at least 25% in the five years before. A crash means that they fell by at least 10% in the five years after. Both are adjusted for inflation:

| Job crisis | Crashes after a big boom | Crashes without a big boom |
|---|---|---|
| around 1980 | 5 of 5 | 22 of 30 |
| around 1990 | **10 of 12** | **0 of 5** |
| around 2000 | 0 of 2 | 0 of 12 |
| around 2007 | 22 of 22 | **21 of 24** |
| Covid | 0 of 5 | 0 of 13 |

- **Around 1990,** only states with a big boom crashed.
- **Around 2007,** almost all states crashed, with or without a boom. The likely reason is that lending collapsed across the whole country.
- **Around 1980,** high inflation hid the declines. Prices rarely fell before inflation, but homes lost 14% of their real value on average.

**Today, one half of this combination is in place.** By 2022, 26 of 50 states had seen a big boom. The job crisis is missing: over the last two years, unemployment did not rise by more than 1.7 points in any state.

## Why did prices fall elsewhere but not in the US?

![House prices after the peak in five countries](bilder/5_countries.png)

After the pandemic boom, real prices fell sharply in several countries, but not in the US as a whole. To see how unusual that is, I looked at 26 countries since 1975. A boom means that prices rose by at least 25% in five years after inflation. A crash means that they then fell by at least 10%, during the boom or in the five years after it.

**A crash after a boom is common.** Of 58 booms with a known outcome, 41 ended in a crash. The latest US boom is still open, because five years have not passed yet.

I then compared up to 14 countries whose boom ended in 2021 or later. None of my explanations is enough on its own:

| Possible reason | Correlation with the price change | What I conclude |
|---|---|---|
| Size of the boom | 0.07 | No link. The booms in the US (35%) and Germany (36%) were almost equal, but prices fell by 2% and 23%. |
| Rising unemployment | -0.65 | Clear link, but in Canada, Germany and Sweden prices fell by 16% to 20% before unemployment rose. It may have made the decline longer, but it did not start it. |
| Long fixed mortgage rates | 0.41 | Without the US it is only 0.06. This may protect the US, but one country cannot prove it. |
| More new homes | -0.50 | Countries that built more also grew faster (r = 0.82). After subtracting the homes needed for new residents, the link points the other way (0.32). |

**Rising debt does not separate crashes from soft landings either.** For 42 of these booms there is data on household debt. In the five years before the price peak, debt grew by 11.0 points of GDP on average when a crash followed, and by 11.3 points when none did. More debt went along with slightly deeper declines (r = -0.33), but without Ireland this link is weak (-0.17). This does not contradict [research showing](https://www.nber.org/papers/w21486) that credit-driven bubbles do more damage to the economy. My question here was only whether prices fall.

**What this means for the US:** Job losses are not the only way prices can fall. In other countries they fell without them.

**Be careful with these numbers:** There are only 10 to 14 countries. The mortgage terms are rough values from a [study](https://fnce.wharton.upenn.edu/wp-content/uploads/2025/08/LuLiu7_2025.pdf). The construction figures are [estimates based on OECD data](https://nomads.com/housing-affordability-vs-homes-built).

<p align="center"><img src="bilder/china.gif" alt="Trump saying China" width="360"></p>

## China: a crash that started with the builders

![Where China's property developers got their money](bilder/6_china_developers.png)

In China, real house prices have fallen by about 26% since mid-2021. Household debt was much lower than in the US before 2008 (60% of GDP in 2021, compared with 94% in the US in 2006). The weak point was the business model of the developers:

1. **Expensive land.** In 2019, local governments got [38% of their revenue](https://sccei.fsi.stanford.edu/node/37519) from land sales and land-backed financing, so they benefited from high prices.
2. **Steady demand.** Families put their savings into homes, partly because they had [few other ways to invest](https://nber.org/system/files/working_papers/w25297/w25297.pdf).
3. **Selling before building.** Developers relied on [high debt and fast turnover](https://www.rba.gov.au/publications/bulletin/2022/sep/evolving-financial-stress-in-chinas-property-development-sector.html). They sold homes before they were finished, and that money helped to pay for the next projects. In [2021](https://www.stats.gov.cn/english/PressRelease/202201/t20220118_1826502.html), 53% of their funds came from home buyers and only 12% from bank loans.
4. **The trigger.** In 2020, the government [limited how much new debt](https://www.caixinglobal.com/2020-09-02/developers-face-new-debt-limits-as-property-crackdown-continues-101600521.html) developers could take on. Evergrande broke all three limits.
5. **The spiral.** Without new loans, building sites stalled. Buyers feared for their deposits and stayed away. By [2025](https://www.stats.gov.cn/english/PressRelease/202601/t20260120_1962353.html), the money coming from buyers had fallen by 61%.

A bicycle only stays upright while it is moving. This model only worked while new buyers kept coming. The order of steps 4 and 5 is my interpretation. Falling prices may also have scared buyers away first.

**Could this happen in the US?** US builders are under pressure too. In 2026 there were on average 117,000 finished but unsold new homes, more than in 2005 (107,000) but fewer than in 2007 (185,000). The median price of a new home has fallen by 6% since 2022. But US buyers usually pay a deposit of only [1% to 3%](https://dreamfindershomes.com/blog/what-is-earnest-money/), often held in a separate account. A builder in trouble is therefore less likely to start the same spiral.

## The Bay Area: a quiet crash

![Bay Area house prices since the peak](bilder/7_bay_area.png)

From May 2022 to September 2026, prices in the San Francisco metro area fell by 4% before inflation and by **17% after inflation**. For the US as a whole, the real decline is only 4%. By my own definition (at least 10% after a boom), the Bay Area has already had a crash. It is easy to miss because the price tags hardly changed.

The region is also splitting. These are Redfin's [median sale prices](https://www.redfin.com/news/home-prices-sales-slip/) for November 2026, compared with a year earlier:

| Metro area | Change |
|---|---|
| San Francisco | +12.5% |
| Oakland | +5.7% |
| San Jose | -6.4% |

Redfin links the jump in San Francisco to wealth from the AI boom. Median prices also move when more expensive homes are sold, so single months should not be taken too literally.

### Forecast for San Jose in 2027

**My expectation: roughly flat before inflation, and slightly down after inflation.** Three things point in that direction:

- **History.** In the FHFA index, San Jose prices fell 2.1% over the last year. After similar small declines (0% to 5%), the middle result for the following year was -0.5%. Half of the results were between -2.2% and +3.1%.
- **Other forecasts.** Realtor.com expects [-1.2%](https://www.foxbusiness.com/economy/home-prices-expected-fall-11-major-markets-next-year), and Zillow expects [+1.3%](https://emoryfinancial.com/insights/2027-housing-market-forecasts-california-buyers-sellers).
- **Interest rates.** The Fed expects to raise rates further in 2027, and Zillow expects [mortgage rates above 7%](https://www.zillow.com/learn/housing-market-predictions/) until at least September. Cheaper loans are unlikely to push prices up soon.

With inflation of [about 2.4%](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20261209.htm) in 2027, as the Fed expects, flat prices would mean a real decline of 2% to 3%.

**How wrong could this be?** Very. After similar small declines, the results ranged from -14.5% (2007 to 2008) to +10.4% (2012 to 2013). The 36 quarters behind these numbers come from only a few separate periods. The biggest risk is the AI boom: if it ends, jobs, stock wealth and home prices in the region could fall together.

## Outlook for the US

I cannot say *when* prices will fall. The data can only show what would have to happen first. The scenarios are sorted by how far prices would fall. Which one is most likely is my own judgement, not a calculated probability.

| Scenario | What would have to happen | House prices |
|---|---|---|
| **Standstill** (most likely) | Unemployment stays low. The Fed expects [4.2% through 2029](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20261209.htm). | [Ten national forecasts for 2027](https://nowbam.com/2027-forecast-comparison-what-10-housing-forecasts-say-about-next-year/) range from flat to +2%, so slightly down after inflation |
| **Slow decline** | A long job crisis in states that had a big boom, as in California from 1990 | Roughly -12% over six years, more after inflation |
| **Decline without job losses** | Buyers can no longer afford the prices, and owners sell anyway although most still have work. This happened in Germany and Canada after 2021, but my comparison could not show why it happened there and not in the US. | About -23% in Germany and -29% in Canada, after inflation and so far |
| **Crash** | A long job crisis *and* many owners who owe more than their home is worth | As in California from 2006: about -40% |

**Warning signs to watch:**

1. Unemployment stays two points above its low for more than a year.
2. More owners fall behind on their mortgage.
3. More mortgages are larger than the home's value.

One protection is slowly fading. Loans below 4% fell from 65% of all mortgages in early 2022 to 48% in Q3 2026, while loans at 6% or more rose from 8% to 24%.

## Limits

- These are correlations. They do not prove what caused what.
- State averages hide differences between cities and neighbourhoods. This matters most for investors (H2, H3, H6).
- The result depends on the index. Since early 2022, inflation-adjusted prices are down about 3% in the Case-Shiller index but up about 8% in the Dallas Fed index.
- The two large price drops in the data come from very few crises, so the outlook rests on few examples.
- The states in one crisis are not independent of each other. The table of job crises has 130 cases, but only five crises.
- The figures for China's developers show what happened, not what caused it.
- Some figures were calculated outside the numbered scripts, for example H6. They do not have their own R script yet.

## Run it yourself

You need R and the packages `ggplot2` and `readxl`. Open `Property prices USA.Rproj` in RStudio and run the scripts in order.

**Data:** Raw data is not in this repository. Many scripts download their own files into `daten_roh/`. Save the rest there by hand:

- From [FRED](https://fred.stlouisfed.org/), one CSV per series: `CSUSHPISA`, `MORTGAGE30US`, `ACTLISCOUUS`, `NEWLISCOUUS`, `A229RX0`, `UNRATE`, `HOUST`, `PERMIT`, `COMPUTNSA`, `HSN1F`, `HNFSUSNSA`, `MSACSR`
- From the Federal Reserve's [Distributional Financial Accounts](https://www.federalreserve.gov/releases/z1/dataviz/dfa/): the raw data [ZIP](https://www.federalreserve.gov/releases/z1/dataviz/download/zips/dfa.zip), unzipped into `daten_roh/dfa/`
- From the Dallas Fed's [International House Price Database](https://www.dallasfed.org/research/international/houseprice): the file `hp2602.xlsx`

Two small tables that I compiled from data.census.gov are included in `daten_roh/`.

| Script | Topic |
|---|---|
| `01`, `02` | Load data, house prices before and after inflation |
| `03` to `06` | Links between prices, rates, listings and other series |
| `07`, `08`, `15` | Older owners (H1) |
| `09`, `10`, `billige Kredite` | Cheap old mortgages (H4) |
| `11`, `14` | Construction (H8) and all factors together |
| `12` | Owners and renters, number and share (H2, H3) |
| `13` | Unemployment and prices (H5) |
| `16` | Price cuts (H7) |
| `17` | Affordability (H9) |
| `vergleich in CA` | California in three downturns |
| `18` | House prices in China, Japan and the US after a peak |
| `19`, `21` to `24`, `26` | Comparison with other countries |
| `25` | Cheap mortgages and prices by state |
| `27`, `28` | Household and company debt before price peaks |
| `29`, `30` | Developers in China and builders in the US |
| `31`, `33` | Bay Area since 2022 and forecast for San Jose |
| `32` | Booms and job crises by state |
| `34` | Wages and house prices, before and after inflation |
| `20` | Charts for this page |

Some scripts build on earlier ones: run `03` before `04`; `10`, `11` and `13` before `14`; `10` and `11` before `15`; `19` and `21` before `22` to `24`; `24` before `26`; `19` before `28`; `11` and `13` before `32`; and `31` before `20`.

## Sources

- [FRED, Federal Reserve Bank of St. Louis](https://fred.stlouisfed.org/): prices, mortgage rates, wages, unemployment, listings, building permits
- [National Mortgage Database, FHFA](https://www.fhfa.gov/data/nmdb): mortgage rates, loan-to-value, late payments
- [Distributional Financial Accounts, Federal Reserve](https://www.federalreserve.gov/releases/z1/dataviz/dfa/): real estate wealth by age
- [Housing Vacancy Survey, US Census Bureau](https://www.census.gov/housing/hvs/), via FRED: number of owner and renter households
- [American Community Survey, US Census Bureau](https://data.census.gov/): owners, renters and rents (tables B25007, B25128, B25064)
- [Realtor.com Investor Report 2025](https://finviz.com/news/77098/investor-selling-reaches-a-record-high-as-market-dynamics-shift-according-to-realtorcom-report): investor share by state
- [International House Price Database, Dallas Fed](https://www.dallasfed.org/research/international/houseprice): second price index and 26 countries
- [National Bureau of Statistics of China](https://www.stats.gov.cn/english/): funds of property developers, annual reports for 2020 to 2025
- [Bank for International Settlements](https://www.bis.org/), via FRED: household and company debt, house prices in China

This project is for curiosity and learning and is not financial advice.
