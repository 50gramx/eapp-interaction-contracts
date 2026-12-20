# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Add Lean UX hypothesis to work so I can use Portfolio.

  @EALC27409 @EAIV27378 @EAIV27379 @EAIV27050.uid @EAIV27371
  Scenario: Add Lean UX hypothesis capability executes
    Given EAIV27378 (Lean UX hypothesis New Name) is set to "test-value"
    And EAIV27379 (Lean UX hypothesis New Product) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27409 (Add Lean UX hypothesis) is invoked
    Then EAIV27371 (Lean UX hypothesis Saved) is not empty
