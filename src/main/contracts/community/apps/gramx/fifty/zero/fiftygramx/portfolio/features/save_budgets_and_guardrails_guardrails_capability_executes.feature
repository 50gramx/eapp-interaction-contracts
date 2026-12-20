# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Budgets and guardrails Guardrails to work so I can use Portfolio.

  @EALC27496 @EAIV27443 @EAIV27456 @EAIV27457 @EAIV27458 @EAIV27459 @EAIV27460 @EAIV27050.uid @EAIV27448 @EAIV27442
  Scenario: Save Budgets and guardrails Guardrails capability executes
    Given EAIV27443 (Budgets and guardrails Id) is set to "test-value"
    And EAIV27456 (Budgets and guardrails Guardrails Spend limit (whole currency units)) is set to "test-value"
    And EAIV27457 (Budgets and guardrails Guardrails Share of capacity for enablers (percent)) is set to "test-value"
    And EAIV27458 (Budgets and guardrails Guardrails Guardrail state (worked out)) is set to "test-value"
    And EAIV27459 (Budgets and guardrails Guardrails Approval (worked out)) is set to "test-value"
    And EAIV27460 (Budgets and guardrails Guardrails Owner) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27448 (Budgets and guardrails Revision) is set to "test-value"
    When capability EALC27496 (Save Budgets and guardrails Guardrails) is invoked
    Then EAIV27442 (Budgets and guardrails Saved) is not empty
