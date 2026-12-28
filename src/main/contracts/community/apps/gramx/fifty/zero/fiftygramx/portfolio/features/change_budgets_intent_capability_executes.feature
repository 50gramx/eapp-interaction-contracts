# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Change Budgets intent to work so I can use Portfolio.

  @EALC76101 @EAIV27444 @EAIV76121
  Scenario: Change Budgets intent capability executes
    Given the Portfolio eApp is open
    When capability EALC76101 (Change Budgets intent) is invoked
    Then EAIV27444 (Budgets and guardrails Section Key) is not empty
    Then EAIV76121 (Budgets Section Title) is not empty
