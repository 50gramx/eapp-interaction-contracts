# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Business figures section to work so I can use Portfolio.

  @EALC27388 @EAIV27331 @EAIV27332 @EAIV27333 @EAIV27335 @EAIV27334 @EAIV27050.uid @EAIV27336 @EAIV27330
  Scenario: Save Business figures section capability executes
    Given EAIV27331 (Business figures Id) is set to "test-value"
    And EAIV27332 (Business figures Section Key) is set to "test-value"
    And EAIV27333 (Business figures Words) is set to "test-value"
    And EAIV27335 (Business figures Label) is set to "test-value"
    And EAIV27334 (Business figures Owner) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27336 (Business figures Revision) is set to "test-value"
    When capability EALC27388 (Save Business figures section) is invoked
    Then EAIV27330 (Business figures Saved) is not empty
