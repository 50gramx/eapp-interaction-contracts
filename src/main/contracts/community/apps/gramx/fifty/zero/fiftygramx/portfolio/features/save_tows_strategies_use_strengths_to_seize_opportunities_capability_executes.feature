# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save TOWS strategies Use strengths to seize opportunities to work so I can use Portfolio.

  @EALC27526 @EAIV27482 @EAIV27488 @EAIV27489 @EAIV27490 @EAIV27050.uid @EAIV27487 @EAIV27481
  Scenario: Save TOWS strategies Use strengths to seize opportunities capability executes
    Given EAIV27482 (TOWS strategies Id) is set to "test-value"
    And EAIV27488 (TOWS strategies Use strengths to seize opportunities Epic (the epic that carries it)) is set to "test-value"
    And EAIV27489 (TOWS strategies Use strengths to seize opportunities Epic name (worked out)) is set to "test-value"
    And EAIV27490 (TOWS strategies Use strengths to seize opportunities Owner) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27487 (TOWS strategies Revision) is set to "test-value"
    When capability EALC27526 (Save TOWS strategies Use strengths to seize opportunities) is invoked
    Then EAIV27481 (TOWS strategies Saved) is not empty
