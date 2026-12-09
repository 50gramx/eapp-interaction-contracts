# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Budgets and guardrails Budget for the period to work so I can use Portfolio.

  @EALC27495 @EAIV27443 @EAIV27449 @EAIV27450 @EAIV27451 @EAIV27452 @EAIV27453 @EAIV27454 @EAIV27455 @EAIV27050.uid @EAIV27448 @EAIV27442
  Scenario: Save Budgets and guardrails Budget for the period capability executes
    Given EAIV27443 (Budgets and guardrails Id) is set to "test-value"
    And EAIV27449 (Budgets and guardrails Budget for the period Period (for example 2027 Q1)) is set to "test-value"
    And EAIV27450 (Budgets and guardrails Budget for the period Allocated (whole currency units)) is set to "test-value"
    And EAIV27451 (Budgets and guardrails Budget for the period Spent (whole currency units, typed until Pay is connected)) is set to "test-value"
    And EAIV27452 (Budgets and guardrails Budget for the period Committed by epics (whole currency units)) is set to "test-value"
    And EAIV27453 (Budgets and guardrails Budget for the period Remaining (worked out)) is set to "test-value"
    And EAIV27454 (Budgets and guardrails Budget for the period Used (worked out)) is set to "test-value"
    And EAIV27455 (Budgets and guardrails Budget for the period Owner) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27448 (Budgets and guardrails Revision) is set to "test-value"
    When capability EALC27495 (Save Budgets and guardrails Budget for the period) is invoked
    Then EAIV27442 (Budgets and guardrails Saved) is not empty
