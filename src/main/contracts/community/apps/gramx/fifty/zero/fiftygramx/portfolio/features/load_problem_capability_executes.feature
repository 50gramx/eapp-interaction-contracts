# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Problem to work so I can use Portfolio.

  @EALC27655 @EAIV27010 @EAIV27050.uid @EAIV27628
  Scenario: Load Problem capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27655 (Load Problem) is invoked
    Then EAIV27628 (Strategy Answer) is not empty
