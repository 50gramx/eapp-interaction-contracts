# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Budgets and guardrails label Customer accepted to work so I can use Portfolio.

  @EALC27492 @EAIV27447
  Scenario: Pick Budgets and guardrails label Customer accepted capability executes
    Given the Portfolio eApp is open
    When capability EALC27492 (Pick Budgets and guardrails label Customer accepted) is invoked
    Then EAIV27447 (Budgets and guardrails Label) is not empty
