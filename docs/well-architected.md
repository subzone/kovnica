---
title: Well-Architected
description: Where the six Well-Architected pillars appear in the Kovnica process.
---

# Well-Architected

Kovnica uses the six pillars of the [AWS Well-Architected Framework](https://docs.aws.amazon.com/wellarchitected/latest/framework/the-pillars-of-the-framework.html) as a checklist while a change is planned, built and released. It does not run the AWS Well-Architected Tool, and its review is not an official one.

## Where the pillars appear

| Step | What happens |
| --- | --- |
| Intent | The questions cover data rules, load, acceptable downtime and cost limits |
| Requirements | `prd.md` lists a quality need for each pillar, or "Not stated" |
| Design | `plan.md` has a finding, a risk of high, medium or low, and an action for each pillar |
| Your approval | You see the high risks and the estimated cloud cost before you approve |
| Build | Threat mitigations are tasks, so they get code, tests and a review |
| Verify | The security engineer checks each planned mitigation against the code |
| Release | You see the expected change in cloud cost and the exact way back |

## What the agents are told to do

**Operational excellence**
- Keep decisions, work logs and releases with the code.
- Give every deployment a health check, a time limit and a rule against two runs at once.
- Set log retention, and add an alarm for the failure that would hurt users most.

**Security**
- Give each environment its own identity with the least access that works.
- Use short-lived credentials from the CI's identity provider, never stored cloud keys.
- Pin third-party actions to a full commit ID.
- Run scans on every pull request, and don't let a change switch off the check that guards it.

**Reliability**
- Build once, and deploy the same artifact to dev, QA and production.
- Keep a tested way back to the previous version.
- Make each database change safe to deploy before the code that uses it, and reversible.

**Performance efficiency**
- Write load and response needs as numbers that a test can check, when the brief supports them.

**Cost optimization**
- Estimate the cloud cost with its source, or mark it as an estimate. Tag cloud resources.
- [Match the model to the job](cost.md).

**Sustainability**
- Review it in the plan like the other pillars. The agents have no further specific rules for it.

These are instructions to the agents. The review is only as good as your answers, so read it as a draft from a colleague.

## AWS and other clouds

The DevOps engineer has specific rules for GitHub Actions with AWS. For other CI tools and clouds, it follows the general rules above and extends the tools you already have. No combination has been [tested with a real cloud account](tested.md).
