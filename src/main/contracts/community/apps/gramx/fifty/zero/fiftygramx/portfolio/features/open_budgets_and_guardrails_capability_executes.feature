# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open Budgets and guardrails to work so I can use Portfolio.

  @EALC27481 @EAIV27050.uid @EAIV27438
  Scenario: Open Budgets and guardrails capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27481 (Open Budgets and guardrails) is invoked
    Then EAIV27438 (Budget List) is not empty
