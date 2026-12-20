# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pass Input to work so I can use Portfolio.

  @EALC27647 @EAIV27010 @EAIV27050.uid @EAIV27637 @EAIV27628
  Scenario: Pass Input capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27637 (Input Pass To) is set to "test-value"
    When capability EALC27647 (Pass Input) is invoked
    Then EAIV27628 (Strategy Answer) is not empty
