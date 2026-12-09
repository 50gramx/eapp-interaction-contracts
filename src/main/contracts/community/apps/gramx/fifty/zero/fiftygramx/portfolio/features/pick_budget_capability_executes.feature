# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Budget to work so I can use Portfolio.

  @EALC27483 @EAIV27443
  Scenario: Pick Budget capability executes
    Given the Portfolio eApp is open
    When capability EALC27483 (Pick Budget) is invoked
    Then EAIV27443 (Budgets and guardrails Id) is not empty
