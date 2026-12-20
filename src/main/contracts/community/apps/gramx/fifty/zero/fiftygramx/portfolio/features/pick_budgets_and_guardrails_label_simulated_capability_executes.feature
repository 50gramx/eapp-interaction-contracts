# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Budgets and guardrails label Simulated to work so I can use Portfolio.

  @EALC27488 @EAIV27447
  Scenario: Pick Budgets and guardrails label Simulated capability executes
    Given the Portfolio eApp is open
    When capability EALC27488 (Pick Budgets and guardrails label Simulated) is invoked
    Then EAIV27447 (Budgets and guardrails Label) is not empty
