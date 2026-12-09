# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Budgets and guardrails section to work so I can use Portfolio.

  @EALC27494 @EAIV27443 @EAIV27444 @EAIV27445 @EAIV27447 @EAIV27446 @EAIV27050.uid @EAIV27448 @EAIV27442
  Scenario: Save Budgets and guardrails section capability executes
    Given EAIV27443 (Budgets and guardrails Id) is set to "test-value"
    And EAIV27444 (Budgets and guardrails Section Key) is set to "test-value"
    And EAIV27445 (Budgets and guardrails Words) is set to "test-value"
    And EAIV27447 (Budgets and guardrails Label) is set to "test-value"
    And EAIV27446 (Budgets and guardrails Owner) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27448 (Budgets and guardrails Revision) is set to "test-value"
    When capability EALC27494 (Save Budgets and guardrails section) is invoked
    Then EAIV27442 (Budgets and guardrails Saved) is not empty
