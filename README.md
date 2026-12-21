# Geopolitical Risk Assessment Using a Fuzzy Logic Inference System

Analysts describe countries in fuzzy terms: "fairly tense", "fragile institutions", "moderately dependent on aid". Nobody has an exact number for where "moderate" stops and "high" starts. This project turns that kind of reasoning into a working model. It's a Mamdani fuzzy inference system, built in MATLAB, that takes four indicators for a country and returns a single geopolitical risk score from 0 to 100.

## What it does

You give it four numbers, each on a 0 to 10 scale where 0 is the safest condition and 10 is the most dangerous:

| Input | What it captures |
|---|---|
| Political Stability | How legitimate and effective government institutions are (0 = consolidated democracy, 10 = collapsed state) |
| Military Tension | How close the country is to armed conflict (0 = peaceful, 10 = active war) |
| Economic Fragility | Inflation, public debt and unemployment rolled into one stress measure |
| External Dependency | Reliance on foreign aid or a narrow set of trade partners |

It gives you back one score from 0 to 100, which maps to a label:

| Score | Label |
|---|---|
| 0 to 20 | Very Low |
| 20 to 40 | Low |
| 40 to 60 | Medium |
| 60 to 80 | High |
| 80 to 100 | Very High |

## Why fuzzy logic?

- **It's interpretable.** Every score traces back to plain-language IF-THEN rules, so an assessment can be explained and challenged.
- **It needs no training data.** The knowledge is written in as expert rules. That matters here because there's no widely agreed, labelled dataset of country risk scores with verified outcomes.
- **It fits the problem.** The logic comes from human judgment about vague concepts, not from patterns in historical data.

## How it works

The system uses the standard Mamdani pipeline, set up with `mamfis()`:

1. **Fuzzification** turns each crisp input into membership degrees. A stability score of 4.0, for example, is about 0.33 Low and 0.50 Medium at the same time.
2. **Rule evaluation** uses AND = minimum.
3. **Aggregation** uses maximum.
4. **Defuzzification** uses the centroid (centre of gravity) method.

### Membership functions

All four inputs share the same shapes, since they share the same 0 to 10 scale:

- **Low:** trapezoid `[0 0 3 6]`
- **Medium:** triangle `[2 5 8]`
- **High:** trapezoid `[4 7 10 10]`

The output has five sets (Very Low, Low, Medium, High, Very High) spread across 0 to 100. I used five instead of three so the system can tell a 48 from a 58, even though both are technically "Medium".

### Rule base

There are 28 rules: 22 main rules plus 6 gap-filling rules I added later. The design follows three ideas:

- Political stability is the foundation. Collapsed institutions mean elevated risk regardless of the rest.
- Military tension and economic fragility compound each other. Both being high at once means extreme risk.
- External dependency is an amplifier. It makes fragile situations worse but does little on its own in stable countries.

Three of the rules anchor the extremes, each modelled on a real country profile:

- **Libya (Very High):** low stability, high tension, high fragility and high dependency.
- **Morocco (Medium):** everything sits in the middle.
- **Norway (Very Low):** high stability, low tension, low fragility and low dependency.

## Running it

You'll need MATLAB with the **Fuzzy Logic Toolbox**.

1. Clone or download this repo.
2. Open `geopolitical_risk_fis.m` in MATLAB (swap in your actual filename).
3. Hit **Run**.

Everything lives in one script. It builds the FIS, evaluates the four country profiles and prints their scores. The plotting functions (`plotmf`, `gensurf`) produce the membership function plots and the 3D surface plots.

To score your own country, call `evalfis` with the four inputs in this order:

```matlab
% [PoliticalStability, MilitaryTension, EconomicFragility, ExternalDependency]
score = evalfis(fis, [6.0, 4.0, 6.0, 5.5]);
fprintf('Risk Score: %.1f / 100\n', score);
```

## Results

I tested it with four real country profiles and 30 synthetic test cases.

| Country | Stability | Tension | Fragility | Dependency | Score | Level |
|---|---|---|---|---|---|---|
| Norway | 9.5 | 1.0 | 1.5 | 2.0 | 9.0 | Very Low |
| Morocco | 6.0 | 4.0 | 6.0 | 5.5 | 48.8 | Medium |
| Egypt | 4.5 | 5.0 | 7.0 | 6.5 | 67.0 | High |
| Libya | 1.5 | 8.5 | 7.5 | 6.5 | 90.5 | Very High |

The ordering comes out as Norway, then Morocco, then Egypt, then Libya, which is what you'd expect. The gaps between the scores look sensible too.

The country input values are my own estimates on the 0 to 10 scale. They were informed by the World Bank Worldwide Governance Indicators, the Global Peace Index and IMF World Economic Outlook data. They aren't direct extractions, because each of those sources uses a different scale and methodology.

The 30 synthetic tests covered obvious extremes, boundary cases and contradictory inputs. Outputs rose steadily as any risk input rose, and the surface plots show smooth gradients with no sudden jumps.

## Things that went wrong along the way

The biggest problem was **dead zones**: input combinations where no rule fired, so MATLAB quietly returned the midpoint of 50 with a warning. The membership functions didn't overlap enough at the transition points. I fixed it by widening the membership functions and adding six gap-filling rules.

## Limitations

- **Incomplete rule coverage.** 28 of the 81 possible input combinations have explicit rules. The rest rely on neighbouring rules partly firing.
- **Equal weighting.** Every input counts the same, even though political stability probably matters more than external dependency.
- **Static snapshot.** A country sliding from 7.0 to 5.0 stability gets the same score as one that has sat at 5.0 for years.

## Where I'd take it next

- Write out all 81 rules.
- Weight the rules, or use a hierarchical fuzzy structure where primary inputs feed intermediate variables.
- Add a trend input so the system can see which way a country is heading.

## References

- Zadeh, L.A. (1965). Fuzzy sets. *Information and Control*, 8(3), pp.338-353.
- Hájek, P. and Olej, V. (2019). A fuzzy approach for the estimation of foreign investment risk based on values of rating indices. *Risk Management*, 21(3), pp.183-210.
- Society of Actuaries (2013). *Applying Fuzzy Logic to Risk Assessment and Decision-Making*.
- Society of Actuaries (2015). *Risk Assessment Applications of Fuzzy Logic*.
- World Bank (2024). *Worldwide Governance Indicators*.
- Institute for Economics and Peace (2024). *Global Peace Index 2024*.
- International Monetary Fund (2024). *World Economic Outlook Database*.
