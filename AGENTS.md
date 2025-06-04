# Agents

## Analysis Agent
Moduli: `src/components/survey/analysis/AnalysisPanel.tsx`,
        `src/components/survey/analysis/StatisticalInsights.tsx`,
        `src/components/survey/analysis/ResponsesProcessor.ts`,
        `src/components/survey/analysis/useAnswersTab.ts`, ...

The analysis workflow begins in **useAnswersTab**, which fetches survey answers
and employs **ResponsesProcessor** to transform raw submissions into
`ProcessedResponseGroup` records with counts and percentages. Those records feed
the list of response cards and drive the selection state for the analysis panel.

When a card is expanded, **AnalysisPanel** displays different tabs including the
**StatisticalInsights** view. That component calculates summary metrics like
mode, median and weighted averages (for Likert scales) and outputs accessible
text alongside charts rendered by other analysis components. Together these
modules allow users to filter responses, switch chart types and view detailed
insights about each question.
