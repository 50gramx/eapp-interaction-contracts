# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open Lean UX hypothesis to work so I can use Portfolio.

  @EALC27407 @EAIV27050.uid @EAIV27367
  Scenario: Open Lean UX hypothesis capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27407 (Open Lean UX hypothesis) is invoked
    Then EAIV27367 (Hypothesis List) is not empty
