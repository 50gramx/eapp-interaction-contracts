# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Cast Vote to work so I can use Portfolio.

  @EALC27611 @EAIV27010 @EAIV27050.uid @EAIV27595 @EAIV27594
  Scenario: Cast Vote capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27595 (Vote Score) is set to "test-value"
    When capability EALC27611 (Cast Vote) is invoked
    Then EAIV27594 (Vote Answer) is not empty
