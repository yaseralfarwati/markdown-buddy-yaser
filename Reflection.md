# Reflection – Markdown Buddy

**Author:** Yaser Alfarwati

**Course:** BDA400 – Data Science Tools and Techniques, Assignment 1

## 1. How did the AI tool help, and where did it fall short?

The biggest help was speed. Claude gave me a full list of README sections in
seconds, and when I gave it a short summary of my project it turned that into
a README draft with headings, a file list and code blocks. Writing that
structure from a blank page would have taken me much longer, especially
because I am still learning Markdown.

It also explained *why* each section matters. For example, I did not think
about adding a data dictionary until the draft listed every column with its
type, and now I can see why someone opening the repo for the first time would
need it.

Where it fell short was the details. The first README draft looked fine at a
glance but had 13 syntax problems when I checked it with `markdownlint`:
headings with no blank line under them, a code block with no language, and
two different bullet styles in the same file. The first seed answer for
Step 1 was also a numbered list with no headings at all, so it was not usable
Markdown until I asked for a revision. The AI does not "see" how the page will
render, so it is easy for small mistakes to slip through.

## 2. How did you check and improve the AI's output?

I used three kinds of checks.

- **Linting:** I ran `markdownlint` on every draft. The first README failed
  with 13 errors; the final README passes with none (I turned off only the
  line-length rule, because GitHub wraps long lines anyway).
- **Comparing with a real repo:** I compared the outline with the README for
  `dplyr` from the tidyverse. It has Overview, Installation, Usage, Getting
  help and Code of conduct. That made me add a **Getting Help** section and a
  short "read the results back into R" example.
- **Rendering:** I knitted `sales_summary.Rmd` and previewed the README with
  GitHub-style styling. The knitted page showed total revenue as **\$501,795**
  while my README said **\$501,794.69**, because `scales::dollar()` rounds to
  whole dollars by default. I fixed it with `accuracy = 0.01` so both files
  match. The preview also showed the floating table of contents was hiding
  the Step 1–6 sub-headings, so I set `collapsed: false`.

The rounding issue taught me the most. Nothing was "wrong" with the code, but
two documents disagreed, and I only caught it by actually looking at the
output instead of trusting the draft.

## 3. What ethical issues come up when using AI for documentation?

**Disclosure.** Anyone reading this repo should know which parts were drafted
by AI. My README ends with an AI Assistance Disclosure that names the tool,
lists the prompts and says what I changed. I also said plainly that the AI
wrote the first versions of the R scripts, not only the Markdown.

**Accuracy is still my responsibility.** If the README says Coffee earned
\$173,622.55, that number has to come from the output files, not from the AI's
wording. I checked every figure in the Results section against
`output/category_summary.csv`.

**Data.** The assignment says to use synthetic data only, so the dataset is
generated with `set.seed(400)` and the README says clearly that it does not
describe a real business. I did not paste any real or personal data into the
AI tool.

**Learning, not just finishing.** It would be easy to copy the AI output and
submit it. Going through the lint errors and the rendering problems one by
one is what actually taught me how Markdown and R Markdown work, so I would
keep that review step even when I am short on time.
