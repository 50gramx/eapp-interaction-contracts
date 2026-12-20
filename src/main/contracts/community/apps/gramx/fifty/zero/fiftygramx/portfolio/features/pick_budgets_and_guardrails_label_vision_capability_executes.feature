# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Budgets and guardrails label Vision to work so I can use Portfolio.

  @EALC27486 @EAIV27447
  Scenario: Pick Budgets and guardrails label Vision capability executes
    Given the Portfolio eApp is open
    When capability EALC27486 (Pick Budgets and guardrails label Vision) is invoked
    Then EAIV27447 (Budgets and guardrails Label) is not empty
