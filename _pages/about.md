---
permalink: /
title: "Hongbin Zhu"
author_profile: true
redirect_from:
  - /about/
  - /about.html
selected:
  - 2027-explanation-failure
  - 2024-hierarchical-fl-convergence
  - 2025-perfedgt
  - 2023-tab-attention
  - 2026-masterkey
---

I am an Associate Professor at the Institute of Financial Technology, Fudan University. I study **trustworthy AI for finance**, with a focus on credit risk and the security of federated learning.

In credit scoring, defaults are relatively rare. My collaborators and I study how this imbalance affects prediction and how to generate synthetic credit records. I also study how financial institutions can train models together while keeping their data local, and how to tell whether a model explanation reflects the way a prediction actually changes.

[Research](/research/) · [Publications](/publications/) · [Google Scholar](https://scholar.google.com/citations?user=2apf6gQAAAAJ)

## Selected publications

{% for key in page.selected %}
{% assign path = '/publication/' | append: key %}
{% assign paper = site.publications | where: 'permalink', path | first %}
{% include paper-entry.html %}
{% endfor %}

[All publications](/publications/)
