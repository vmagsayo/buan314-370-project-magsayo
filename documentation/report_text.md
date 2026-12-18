# Report text (analyst's wording, saved verbatim)

## Introduction

NEM 3.0 reduced the credits homeowners receive for exporting solar power to the grid. Understanding how system costs and ownership preferences have changed since the April 14, 2023 cutoff can help San Diego solar sales managers adjust their pricing and financing strategies.

## Key finding

After the cutoff, median cost per watt for customer-owned systems increased by 28%, from $4.40 to $5.62, while third-party ownership increased from 19.9% to 43.3%.

## Recommendation

Sales managers should strengthen their leasing and PPA offerings and tailor their sales strategies by ZIP code. With 52% of the increase in third-party ownership coming from changes within installer groups, managers should train their sales teams to better present financing options. Another 44% came from changes in installer market share, making it important to monitor lease-heavy competitors.

## Data limitations

Cost data is only reported for customer-owned systems, so I cannot compare the cost of leasing with purchasing. The data only covers SDG&E's service territory, which limits how well the findings apply to other markets. The before-and-after comparisons also do not prove that NEM 3.0 caused the observed changes.

## Prescriptive question

The leasing model helps identify which markets may be more receptive to third-party ownership, while the cost model provides a rough pricing benchmark for customer-owned systems. To determine how reps should allocate their time, a company would need to combine these findings with its own close rates, gross profit per deal, and sales hours required for each financing option. It could then estimate expected gross profit per sales hour and allocate rep time accordingly across markets and financing options.

## AI use

I used Claude Code to write R scripts, generate figures, run statistical models, and maintain documentation. I used Claude to help plan prompts, evaluate decisions, check results, identify errors, and develop and review my interpretations. My AI interactions are documented in `prompt_log.md`. I also used ChatGPT to help evaluate my analytical decisions and draft and refine the wording of my findings, model expectations and interpretations, recommendations, limitations, introduction, executive summary, next steps, and project reflections. I made the final decisions and reviewed the AI-assisted drafts for accuracy.

## Executive summary

This report examines changes in residential solar pricing and ownership patterns across SDG&E's service territory following the April 14, 2023 NEM 3.0 cutoff, using 127,548 interconnected applications. Median cost per watt for customer-owned systems increased by 28%, from $4.40 to $5.62, while third-party ownership increased from 19.9% to 43.3%. Cost per watt was higher after the cutoff in all 12 sufficiently populated size bands, and the increase in third-party ownership remained substantial after excluding the application rush before the deadline. Holding system size and ZIP code constant, the regression models estimated that systems received after the cutoff cost $6,668 more and were 21.5 percentage points more likely to be third-party owned. However, both models are better suited for market-level planning than individual customer decisions given their prediction errors and limited classification performance. Solar sales managers should strengthen their leasing and PPA offerings, tailor their sales strategies by ZIP code, and monitor changes in competitor financing offerings. These findings are limited to SDG&E's service territory and do not establish that NEM 3.0 caused the observed changes. Further model testing and internal sales and profitability data would help managers determine how to allocate sales resources more effectively.

## Problem statements addressed

This report addresses the descriptive and predictive problem statements by examining how residential solar costs and ownership patterns changed after the April 14, 2023 cutoff and modeling both outcomes using system size, application period, and ZIP code.

## Model 2 size slope

Holding ZIP code and period constant, each additional kW of system size is associated with a 1.2 percentage point decrease in the estimated probability of third-party ownership.

## In-sample fit

The cost model explains about 59% of the variation in total system cost, while the ownership model has 75% accuracy compared to a baseline of 73.4%, although both results are based on in-sample performance.

## Additional limitations

The dataset excludes applications that did not result in interconnected systems, so it does not represent everyone who considered installing solar. Reported system costs may also vary in terms of what equipment and installation expenses they include. Both models were evaluated using the same data they were fitted on, so their performance on new observations remains unknown.

## Next steps

In BUAN 381, I would evaluate both models using held-out data to determine how well they perform on new observations. The next step for the prescriptive problem would be to determine how sales reps should split their time between customer-owned and third-party offers. The objective would be to maximize expected gross profit subject to a fixed number of available sales hours. This would require company-specific data on close rates, gross profit per deal, and sales hours required for each financing option.
