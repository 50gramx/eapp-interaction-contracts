# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Cancel Ceremony to work so I can use Portfolio.

  @EALC73298 @EAIV27010 @EAIV27050.uid @EAIV73271
  Scenario: Cancel Ceremony capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC73298 (Cancel Ceremony) is invoked
    Then EAIV73271 (Ceremony Cancel Answer) is not empty
