# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save TOWS strategies Reduce weaknesses and avoid threats to work so I can use Portfolio.

  @EALC27529 @EAIV27482 @EAIV27497 @EAIV27498 @EAIV27499 @EAIV27050.uid @EAIV27487 @EAIV27481
  Scenario: Save TOWS strategies Reduce weaknesses and avoid threats capability executes
    Given EAIV27482 (TOWS strategies Id) is set to "test-value"
    And EAIV27497 (TOWS strategies Reduce weaknesses and avoid threats Epic (the epic that carries it)) is set to "test-value"
    And EAIV27498 (TOWS strategies Reduce weaknesses and avoid threats Epic name (worked out)) is set to "test-value"
    And EAIV27499 (TOWS strategies Reduce weaknesses and avoid threats Owner) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27487 (TOWS strategies Revision) is set to "test-value"
    When capability EALC27529 (Save TOWS strategies Reduce weaknesses and avoid threats) is invoked
    Then EAIV27481 (TOWS strategies Saved) is not empty
