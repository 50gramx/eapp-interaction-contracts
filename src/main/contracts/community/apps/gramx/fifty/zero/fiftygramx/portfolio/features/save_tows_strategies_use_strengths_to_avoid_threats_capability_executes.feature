# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save TOWS strategies Use strengths to avoid threats to work so I can use Portfolio.

  @EALC27528 @EAIV27482 @EAIV27494 @EAIV27495 @EAIV27496 @EAIV27050.uid @EAIV27487 @EAIV27481
  Scenario: Save TOWS strategies Use strengths to avoid threats capability executes
    Given EAIV27482 (TOWS strategies Id) is set to "test-value"
    And EAIV27494 (TOWS strategies Use strengths to avoid threats Epic (the epic that carries it)) is set to "test-value"
    And EAIV27495 (TOWS strategies Use strengths to avoid threats Epic name (worked out)) is set to "test-value"
    And EAIV27496 (TOWS strategies Use strengths to avoid threats Owner) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27487 (TOWS strategies Revision) is set to "test-value"
    When capability EALC27528 (Save TOWS strategies Use strengths to avoid threats) is invoked
    Then EAIV27481 (TOWS strategies Saved) is not empty
