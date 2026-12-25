# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Comments to work so I can use Portfolio.

  @EALC27110 @EAIV27010 @EAIV27124 @EAIV27050.uid @EAIV27110
  Scenario: Load Comments capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27124 (Comment Next Page) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27110 (Load Comments) is invoked
    Then EAIV27110 (Comment Thread) is not empty
