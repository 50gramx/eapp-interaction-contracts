# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Budgets and guardrails section What this budget pays for to work so I can use Portfolio.

  @EALC27484 @EAIV27444
  Scenario: Pick Budgets and guardrails section What this budget pays for capability executes
    Given the Portfolio eApp is open
    When capability EALC27484 (Pick Budgets and guardrails section What this budget pays for) is invoked
    Then EAIV27444 (Budgets and guardrails Section Key) is not empty
