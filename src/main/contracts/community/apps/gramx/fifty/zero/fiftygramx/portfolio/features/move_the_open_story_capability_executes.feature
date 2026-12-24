# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Move The Open Story to work so I can use Portfolio.

  @EALC73242 @EAIV27010 @EAIV73204 @EAIV27050.uid @EAIV31101
  Scenario: Move The Open Story capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV73204 (Where The Open Story Goes) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC73242 (Move The Open Story) is invoked
    Then EAIV31101 (Move Story Answer) is not empty
