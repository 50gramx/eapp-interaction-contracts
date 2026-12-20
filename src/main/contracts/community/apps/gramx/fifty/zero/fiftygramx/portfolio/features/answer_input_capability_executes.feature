# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Answer Input to work so I can use Portfolio.

  @EALC27645 @EAIV27010 @EAIV27050.uid @EAIV27634 @EAIV27635 @EAIV27628
  Scenario: Answer Input capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27634 (Input Answer) is set to "test-value"
    And EAIV27635 (Input Source) is set to "test-value"
    When capability EALC27645 (Answer Input) is invoked
    Then EAIV27628 (Strategy Answer) is not empty
