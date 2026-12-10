# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Home Waiting for your acceptance to work so I can use Portfolio.

  @EALC28825 @EAIV27050.uid @EAIV28867
  Scenario: Load Home Waiting for your acceptance capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC28825 (Load Home Waiting for your acceptance) is invoked
    Then EAIV28867 (Home Waiting for your acceptance Answer) is not empty
