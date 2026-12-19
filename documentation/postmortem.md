# Postmortem

## TASK TABLE

| # | Task | Rating | Evidence | What I had to supply or catch |
|---|---|---|---|---|
| 1 | Brainstorming research questions | Useful with supervision | 12/2: Brainstorming took place in a separate Claude chat and was not recorded in the prompt log. | I supplied my interest in solar energy and the business context. |
| 2 | Refining the problem statements | Useful with supervision | 12/9, 16:41–16:47: The initial prompt was sent blank, followed by 35 identified problems and then 17. | I supplied the three problem statements and reviewed the suggested revisions. |
| 3 | Searching for data | Useful with supervision | October 2026: I found the California DG Stats dataset before the prompt log began. | I located the dataset and determined its relevance to my project. |
| 4 | Checking data viability | Useful with supervision | 12/9, 16:50: Claude Code identified two failed viability criteria and recommended NO-GO. 12/17, 21:22: I decided GO. | I overrode the NO-GO recommendation after evaluating the concerns and emailed DG Stats for licensing clarification. |
| 5 | Collecting data and recording provenance | Strong partner | 12/17, 21:37–21:47: Four UNVERIFIED fields in the provenance documentation were identified and resolved. | I supplied the wording for the citation fields, reviewed the source information, and checked that the provenance documentation was complete. |
| 6 | Cleaning and preprocessing | Useful with supervision | 12/17, 21:57–22:31: Cleaning decisions were implemented. At 22:21, all 16 validation tests passed at that stage. | I finalized the cleaning decisions with AI assistance. Claude Code also corrected the coaching chat's inaccurate cost-per-watt assumption. |
| 7 | Building the codebook | Useful with supervision | 12/17, 21:28: I identified documentation headings that did not match the course requirements. | I had to catch the incorrect headings and ensure the documentation followed the required format. |
| 8 | Exploratory analysis | Useful with supervision | 12/17, 22:58: The rush-period filter was corrected after it was found to include applications received after the cutoff. | ChatGPT identified inconsistent row counts, and I requested verification and correction from Claude Code. |
| 9 | Prototyping the visualizations | Useful with supervision | 12/17, 22:45–22:58: Six figures were generated and titles were revised. Claude Code's color-vision deficiency test also identified a palette issue. | I reviewed the figures and approved revisions to the titles and axis labels. Claude Code independently identified and corrected the palette issue. |
| 10 | The interactive HTML report | Useful with supervision | 12/18, 10:50: Claude Code caught the coaching chat's incorrect Plotly suggestion. At 12:57, an audit identified three missing figures. | I selected the explorer's filters, audience, and purpose and reviewed the report requirements. |
| 11 | Regression models | Useful with supervision | 12/18, 10:55: Both models were fitted. At 11:01, a garbled scenario result required checking, and at 11:18, a double-rounding issue was identified. | I established pre-model expectations with AI assistance, reviewed the results, and replaced a ZIP code after the coaching chat flagged it. |
| 12 | Version control and GitHub | Left more to be desired | 12/17, 21:47: Previously deleted prompt-log entries were restored. | Claude Code identified and reconstructed the missing prompt-log entries. I did not independently catch the loss. |
| 13 | The replication package | Strong partner | 12/18, 11:02: The fresh-copy test reproduced outputs byte for byte, but package restoration was not tested. | I retained the limitation in the postmortem rather than claiming that reproducibility was fully established. |
| 14 | The static report in LaTeX | Useful with supervision | 12/18, 11:39: An overfull table was identified. The final number audit checked 413 numbers, and LaTeX compilation errors required correction. | I reviewed the AI-assisted report text and identified the overfull warning in the Overleaf log. |
| 15 | Preparing the presentation | Waived per Dr. Levkoff | 12/18: Recorded presentation waived per Dr. Levkoff. Slides were designed in the Claude coaching chat from my figures and exported to presentation/slides.pdf. | I chose to include slides as a backup in case the waiver covered only the recording, and reviewed the deck. |

## SIX ANSWERS

### 1. Strongest partner

The number audit on 12/18 was probably the most helpful thing Claude Code did throughout the project. It ran a script that checked every number in my report against my saved output files. The audit started with 343 numbers and ended with 413, with zero mismatches. When Claude Code double-checked the audit's matches, it also found two numbers (1.2 and 59%) that had matched the wrong source by coincidence. I could have gone through the report myself, but I probably would have missed things. Knowing that every number in my report could be traced back to my actual results gave me a lot more confidence before submitting.

### 2. Most left to be desired, and what it cost you

My biggest issue was how often my coaching chat gave me incorrect instructions. It told me that prompt 1.4 was run in a different chat when it wasn't, gave me an estimate of $3-$4 per watt when the median in my own data was $4.59 at the time ($4.61 after final cleaning), and recommended Plotly and Crosstalk even though my CLAUDE.md file specifically prohibited web libraries. The most frustrating example was the postmortem itself. It set me up with 10 tasks when the actual instructions required 15, and it didn't catch that my 1-5 scale should have been the three required rating categories. I had already written out my entire postmortem before realizing I was using the wrong format. A lot of that time could have been saved if I had just checked the course instructions myself.

### 3. A mistake you caught, and one you nearly missed

One mistake I caught on 12/17 was with the March-April rush filter. The filter included April 15-30 even though those dates were after the cutoff. ChatGPT pointed out that the sample sizes looked off, so I asked Claude Code to double-check the filter. The number of observations excluding the rush period plus the observations during the rush period did not add up to the total before the cutoff. The counts were off by 41 and 48 rows. Luckily, fixing the filter did not change my rush-only results ($4.37/W and 16.6%) or any of my main conclusions.

One mistake I almost missed was double rounding on 12/18. The script rounded 21.455 twice, resulting in 21.45 instead of 21.46. The same issue caused a robust standard error to be reported as 112.06 instead of 112.07. These were small differences that I probably never would have noticed on my own, but the number audit caught both.

### 4. An early prompt vs. a late prompt, and what changed

One of my earlier prompts on 12/9 (prompt 1.4) still had [PASTE YOUR THREE STATEMENTS HERE] in it when I sent it. Claude Code had to ask me for the statements, and I ended up going through two more rounds of corrections involving 35 issues and then another 17.

By 12/18, I was much more specific with my prompts. For my final report edits, I provided my exact wording, specified which files to update, and told Claude Code not to change my wording, to properly format special characters in LaTeX, and to let me know if anything I wrote was inconsistent with the data before making changes. That last instruction helped catch that 8 of my 127,548 observations were labeled "APPROVED" rather than "Interconnected." Throughout the project, I learned that being more specific upfront and telling the AI what to verify saved me a lot of time later on.

### 5. What you could do without an assistant, and what you couldn't

Without an AI assistant, I would still have been able to make the decisions behind my analysis. I made and justified all 19 data cleaning decisions, including excluding systems over 50 kW and ending my sample in July 2026 because August was incomplete. I also disagreed with Claude Code's initial no-go recommendation and decided to move forward with the project. I chose to use an after-cutoff indicator rather than a time trend because leasing increased, decreased, and then increased again. I was also able to interpret what my results of $4,280/kW and 21.5 percentage points actually meant.

Where I really needed AI was on the technical side. I relied on Claude Code to write all 12 R scripts, fix LaTeX and Overleaf compilation errors, code the charts in HTML and JavaScript, and manage Git commits and GitHub Pages. I would not have been able to do all of that on my own with the technical skills I had coming into this course.

### 6. Advice for next term's student

Read the actual course instructions yourself before asking AI to help you with the project. I could have avoided a lot of unnecessary work by doing this more consistently. I would also recommend running a final audit that checks every number in your report against your saved outputs before submitting. AI was extremely helpful with coding and catching mistakes throughout my project, but at the end of the day, you are responsible for understanding your analysis and making sure your results actually make sense.

The recorded presentation (Part 12) was waived per Dr. Levkoff.
