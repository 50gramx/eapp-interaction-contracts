# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Start Empty Space to work so I can use Portfolio.

  @EALC31207 @EAIV27050.uid @EAIV31209 @EAIV31210
  Scenario: Start Empty Space capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV31209 (Space Key) is set to "test-value"
    When capability EALC31207 (Start Empty Space) is invoked
    Then EAIV31210 (Space Start Answer) is not empty
