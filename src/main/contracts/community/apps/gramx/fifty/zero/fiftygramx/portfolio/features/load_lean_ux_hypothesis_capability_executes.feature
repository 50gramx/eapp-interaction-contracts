# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Lean UX hypothesis to work so I can use Portfolio.

  @EALC27408 @EAIV27372 @EAIV27050.uid @EAIV27368
  Scenario: Load Lean UX hypothesis capability executes
    Given EAIV27372 (Lean UX hypothesis Id) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27408 (Load Lean UX hypothesis) is invoked
    Then EAIV27368 (Lean UX hypothesis Vision) is not empty
