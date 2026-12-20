# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Budgets and guardrails label Customer validated to work so I can use Portfolio.

  @EALC27491 @EAIV27447
  Scenario: Pick Budgets and guardrails label Customer validated capability executes
    Given the Portfolio eApp is open
    When capability EALC27491 (Pick Budgets and guardrails label Customer validated) is invoked
    Then EAIV27447 (Budgets and guardrails Label) is not empty
