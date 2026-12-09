# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save TOWS strategies section to work so I can use Portfolio.

  @EALC27525 @EAIV27482 @EAIV27483 @EAIV27484 @EAIV27486 @EAIV27485 @EAIV27050.uid @EAIV27487 @EAIV27481
  Scenario: Save TOWS strategies section capability executes
    Given EAIV27482 (TOWS strategies Id) is set to "test-value"
    And EAIV27483 (TOWS strategies Section Key) is set to "test-value"
    And EAIV27484 (TOWS strategies Words) is set to "test-value"
    And EAIV27486 (TOWS strategies Label) is set to "test-value"
    And EAIV27485 (TOWS strategies Owner) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27487 (TOWS strategies Revision) is set to "test-value"
    When capability EALC27525 (Save TOWS strategies section) is invoked
    Then EAIV27481 (TOWS strategies Saved) is not empty
