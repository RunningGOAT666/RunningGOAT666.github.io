---
title: "A Principled Decomposition of Explanation Failure in Routed Models"
collection: publications
category: conferences
permalink: /publication/2027-explanation-failure
date: 2026-12-17
conference_year: 2027
accepted: true
venue: "ICLR 2027"
citation: "Yandan Tan, Chong Ma, Zhenglai Li, Hongbin Zhu, Yisheng Zou, and Hongfeng Chai. 2027."
excerpt: "Why can a feature score predict the wrong direction of change when a feature is replaced?"
---

In a routed model, replacing a feature can change both the predictions of individual experts and the weights assigned to them. We trace discrepancies between local feature scores and actual prediction changes to three sources: the choice of reference, the approximation of each expert’s response, and changes in routing.

Across ten tabular datasets, accounting for routing derivatives improved agreement on the direction of change in 377 of 400 comparisons. Even when the same experts remain active, changes in their weights can reverse the prediction response.
