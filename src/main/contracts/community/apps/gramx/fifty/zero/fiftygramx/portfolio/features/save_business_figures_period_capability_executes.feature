# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Business figures Period to work so I can use Portfolio.

  @EALC27390 @EAIV27331 @EAIV27344 @EAIV27345 @EAIV27346 @EAIV27050.uid @EAIV27336 @EAIV27330
  Scenario: Save Business figures Period capability executes
    Given EAIV27331 (Business figures Id) is set to "test-value"
    And EAIV27344 (Business figures Period State (open or closed)) is set to "test-value"
    And EAIV27345 (Business figures Period Reason for a change to a closed period) is set to "test-value"
    And EAIV27346 (Business figures Period Owner) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27336 (Business figures Revision) is set to "test-value"
    When capability EALC27390 (Save Business figures Period) is invoked
    Then EAIV27330 (Business figures Saved) is not empty
