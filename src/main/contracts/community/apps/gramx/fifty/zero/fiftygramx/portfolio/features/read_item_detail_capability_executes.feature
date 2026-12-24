# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Read Item Detail to work so I can use Portfolio.

  @EALC73241 @EAIV27010 @EAIV27050.uid @EAIV27054
  Scenario: Read Item Detail capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC73241 (Read Item Detail) is invoked
    Then EAIV27054 (Item Detail) is not empty
