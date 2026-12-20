# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Make Improvement to work so I can use Portfolio.

  @EALC27659 @EAIV27010 @EAIV27050.uid @EAIV27652 @EAIV27653 @EAIV27628
  Scenario: Make Improvement capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27652 (Picked Cause) is set to "test-value"
    And EAIV27653 (Improvement Sprint) is set to "test-value"
    When capability EALC27659 (Make Improvement) is invoked
    Then EAIV27628 (Strategy Answer) is not empty
