# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Budgets and guardrails section How spend is decided to work so I can use Portfolio.

  @EALC27485 @EAIV27444
  Scenario: Pick Budgets and guardrails section How spend is decided capability executes
    Given the Portfolio eApp is open
    When capability EALC27485 (Pick Budgets and guardrails section How spend is decided) is invoked
    Then EAIV27444 (Budgets and guardrails Section Key) is not empty
