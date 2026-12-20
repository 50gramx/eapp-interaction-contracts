# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Close Vote to work so I can use Portfolio.

  @EALC27617 @EAIV27010 @EAIV27050.uid @EAIV27594
  Scenario: Close Vote capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27617 (Close Vote) is invoked
    Then EAIV27594 (Vote Answer) is not empty
