# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Vote Cause to work so I can use Portfolio.

  @EALC27657 @EAIV27010 @EAIV27050.uid @EAIV27652 @EAIV27628
  Scenario: Vote Cause capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27652 (Picked Cause) is set to "test-value"
    When capability EALC27657 (Vote Cause) is invoked
    Then EAIV27628 (Strategy Answer) is not empty
