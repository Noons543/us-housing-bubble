# Why don't US house prices fall?

An R project on the US housing market from 2007 to 2026 because I was bored:
Mortgage rates have more than doubled since 2021 and buying a home is about as hard as in 2007. Still, prices have not crashed. I tested ten possible explanations with public data.

**Short answer:** Prices hold because very few owners are *forced* to sell. High rates mainly hurt new buyers. Most owners have a cheap old mortgage, owe far less than their home is worth, and can simply wait.

*Data as of December 2026. The code comments and chart labels in the scripts are in German.*

## What happened to prices

![US house prices since 2007](bilder/1_house_prices.png)

- Since January 2007, prices are up 81% in dollars, but only about 10% after inflation.
- After inflation, prices rose 74% from February 2012 to May 2022.
- Since that peak they have slipped by 4.4%. That is a slow decline, not a crash.

The small gap in the inflation-adjusted line is October 2025, for which no consumer price index is available.

## Buying is as hard as in 2007

![Mortgage payment relative to wages](bilder/2_affordability.png)

The chart compares the monthly payment on a newly bought home with the median full-time wage. From 2019 to 2026, after inflation:

- wages rose 4%
- house prices rose 22%
- the monthly payment on a new purchase rose 65%

So wages did not collapse. Prices and mortgage rates ran away from them. This pressure hits new buyers, not owners who locked in a low rate.

## The ten hypotheses

| | Hypothesis | Result | Main evidence |
|---|---|---|---|
| H1 | Older owners hold on to their homes and keep prices high | Not supported | People aged 55+ hold 62% of real estate wealth (2007: 48%). But states with more older owners have neither fewer new listings (r = -0.01) nor stronger price growth (r = -0.06). |
| H2 | Investors turn owners into renters | Not supported nationally | From 2019 to 2025 the US gained 8.8 million owner households and 2.5 million renter households. |
| H3 | Investors trade homes among themselves and shrink supply | Not supported nationally | Same evidence as H2. Local effects are possible. |
| H4 | Owners stay because of their cheap old mortgage (lock-in) | Partly supported | States with more loans below 4% lost more new listings (r = -0.33). The link disappears once other factors are included. |
| H5 | There are hardly any forced sales | **Supported** | 1.8% of mortgages at banks are delinquent (2010: 11.5%). Only 0.3% of mortgages are larger than the home's value (early 2013: 11.3%). |
| H6 | Investors drive up rents | Not supported at state level | Investor share and rent growth are unrelated (r = 0.06). Population growth fits much better (r = 0.73). |
| H7 | Sellers withdraw their home instead of cutting the price | Partly supported | Both happen. In April 2026, 5.8% of listings were [taken off the market](https://www.redfin.com/news/delistings-relistings-april-2026/), tied for the highest share since March 2020. But 20.8% of listings had a [price cut in September 2026](https://www.prnewswire.com/news-releases/price-cuts-reach-yearly-high-as-inventory-nears-pre-pandemic-levels-realtorcom-september-housing-report-302893453.html) (2019: 17.4%, 2022: 20.2%). Sellers who cut their price lowered it by [7.3% on average](https://www.redfin.com/news/home-price-cuts-2026/) (February 2026). |
| H8 | Too few homes were built, so prices stay high | Partly supported | States that built less before 2020 had stronger price growth from 2023 to 2026 (r = -0.65 between construction and price growth), and the same pattern appears from 2007 to 2010 (r = -0.52). But states that built a lot also grew fast (r = 0.90 with population growth from 2014 to 2019), so I cannot separate the two effects. Only 1.2% of owner homes are empty and for sale (2008: 2.9%). |
| H9 | Homes are so expensive that prices have to fall | Not supported so far | Relative to wages, the monthly payment on a new purchase was about 6% higher in 2026 (yearly average) than in 2007. At the mid-December 2026 mortgage rate of 7.15% it is about 13% higher. After 2007, real prices fell 29% in five years. Since 2022 they have barely moved. High costs keep buyers away, but they do not force owners to sell. |
| H10 | Speculation drives prices | Partly supported | Flips made up [8.4% of sales in 2022](https://newslink.mba.org/servicing-newslink/2023/march/mba-servicing-newslink-tuesday-mar-28-2023/home-flipping-at-18-year-high-but-profits-drop-further/), about the same as [8.2% in 2005](https://www.npr.org/2018/04/17/601925433/a-decade-after-the-bubble-burst-house-flipping-is-on-the-rise). By [Q3 2026](https://www.attomdata.com/news/market-trends/flipping/q3-2026-home-flipping-report/) the share was 6.5% and the typical gross return only 15.8%. |

## Why forced sales matter

![Unemployment and house prices by state](bilder/3_unemployment_states.png)

From 2007 to 2012, prices fell most in the states where unemployment rose most (r = -0.78). Someone who loses their income may have to sell quickly. Someone who keeps it can wait for a better price.

But job losses alone are not enough. California shows this well:

![California after three downturns](bilder/4_california.png)

- **From 1990:** a long job crisis. Prices fell slowly, by about 12% in six years.
- **From 2006:** a long job crisis plus very high debt. Prices fell by about 40% in five years.
- **From 2019 (Covid):** unemployment jumped but recovered quickly. Aid payments, paused mortgages and low rates helped owners, and few homes were for sale. Prices rose.

I also looked at every case since 1979 in which a state's unemployment rate rose by at least two percentage points. When the rise was short, prices never fell by 10% or more (0 of 71 cases). When it lasted, they did in 6 of 61 cases outside the financial crisis and in 25 of 46 cases during it.

## Why did prices fall elsewhere but not in the US?

![House prices after the peak in five countries](bilder/5_countries.png)

After the pandemic boom, prices fell sharply in several countries, but not in the US. To see how unusual that is, I looked at 26 countries since 1975. A boom means that prices rose by at least 25% in five years after inflation. A crash means that they then fell by at least 10%, during the boom or in the five years after it.

**A crash after a boom is common.** Of 58 booms with a known outcome, 41 ended in a crash. The latest US boom is still open, because five years have not passed yet.

I then compared up to 14 countries whose boom ended in 2021 or later. None of my explanations is enough on its own:

| Possible reason | Correlation with the price change | What I conclude |
|---|---|---|
| Size of the boom | 0.07 | No link. The booms in the US (35%) and Germany (36%) were almost equal, but prices fell by 2% and 23%. |
| Rising unemployment | -0.65 | Clear link, but in Canada, Germany and Sweden prices fell by 16% to 20% before unemployment rose. It may have made the decline longer, but it did not start it. |
| Long fixed mortgage rates | 0.41 | Without the US it is only 0.06. This may protect the US, but one country cannot prove it. |
| More new homes | -0.50 | Countries that built more also grew faster (r = 0.82). After subtracting the homes needed for new residents, the link points the other way (0.32). |

**What this means for the US:** Job losses are not the only way prices can fall. In other countries they fell without them.

**Be careful with these numbers:** There are only 10 to 14 countries. The mortgage terms are rough values from a [study](https://fnce.wharton.upenn.edu/wp-content/uploads/2025/08/LuLiu7_2025.pdf). The construction figures are [estimates based on OECD data](https://nomads.com/housing-affordability-vs-homes-built).

## Outlook

I cannot say *when* prices will fall. The data can only show what would have to happen first. The order below is my own judgement, not a calculated probability.

| Scenario | What would have to happen | House prices |
|---|---|---|
| **Standstill** (most likely) | Unemployment stays low. The Fed expects [4.2% through 2029](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20261209.htm). | [Ten national forecasts for 2027](https://nowbam.com/2027-forecast-comparison-what-10-housing-forecasts-say-about-next-year/) range from flat to +2%, so slightly down after inflation |
| **Slow decline** | A long job crisis, as in California from 1990 | Roughly -12% over six years |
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
- Some figures were calculated outside the numbered scripts, for example H6 and the count of unemployment episodes since 1979. They do not have their own R script yet.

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
| `12` | Owners and renters (H2, H3) |
| `13` | Unemployment and prices (H5) |
| `16` | Price cuts (H7) |
| `17` | Affordability (H9) |
| `vergleich in CA` | California in three downturns |
| `18` | House prices in China, Japan and the US after a peak |
| `19`, `21` to `24`, `26` | Comparison with other countries |
| `25` | Cheap mortgages and prices by state |
| `20` | Charts for this page |

Some scripts build on earlier ones: run `03` before `04`; `10`, `11` and `13` before `14`; `10` and `11` before `15`; `19` and `21` before `22` to `24`; and `24` before `26`.

## Sources

- [FRED, Federal Reserve Bank of St. Louis](https://fred.stlouisfed.org/): prices, mortgage rates, wages, unemployment, listings, building permits
- [National Mortgage Database, FHFA](https://www.fhfa.gov/data/nmdb): mortgage rates, loan-to-value, late payments
- [Distributional Financial Accounts, Federal Reserve](https://www.federalreserve.gov/releases/z1/dataviz/dfa/): real estate wealth by age
- [American Community Survey, US Census Bureau](https://data.census.gov/): owners, renters and rents (tables B25007, B25128, B25064)
- [Realtor.com Investor Report 2025](https://finviz.com/news/77098/investor-selling-reaches-a-record-high-as-market-dynamics-shift-according-to-realtorcom-report): investor share by state
- [International House Price Database, Dallas Fed](https://www.dallasfed.org/research/international/houseprice): second price index and 26 countries

This project is for curiosity and learning and is not financial advice.
