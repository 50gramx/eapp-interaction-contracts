# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Budgets and guardrails label Operational to work so I can use Portfolio.

  @EALC27493 @EAIV27447
  Scenario: Pick Budgets and guardrails label Operational capability executes
    Given the Portfolio eApp is open
    When capability EALC27493 (Pick Budgets and guardrails label Operational) is invoked
    Then EAIV27447 (Budgets and guardrails Label) is not empty
