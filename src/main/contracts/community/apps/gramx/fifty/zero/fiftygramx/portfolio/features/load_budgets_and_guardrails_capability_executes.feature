# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Budgets and guardrails to work so I can use Portfolio.

  @EALC27482 @EAIV27443 @EAIV27050.uid @EAIV27439 @EAIV76114 @EAIV76115 @EAIV76116 @EAIV76117
  Scenario: Load Budgets and guardrails capability executes
    Given EAIV27443 (Budgets and guardrails Id) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27482 (Load Budgets and guardrails) is invoked
    Then EAIV27439 (Budgets and guardrails Vision) is not empty
    Then EAIV76114 (Budgets Has Stream) is not empty
    Then EAIV76115 (Budgets Has Allocation) is not empty
    Then EAIV76116 (Budgets Has Spent) is not empty
    Then EAIV76117 (Budgets Has Committed) is not empty
