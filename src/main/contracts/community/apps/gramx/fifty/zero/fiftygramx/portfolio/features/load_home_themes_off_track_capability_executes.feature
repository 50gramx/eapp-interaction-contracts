# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Home Themes off track to work so I can use Portfolio.

  @EALC28823 @EAIV27050.uid @EAIV28861
  Scenario: Load Home Themes off track capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC28823 (Load Home Themes off track) is invoked
    Then EAIV28861 (Home Themes off track Answer) is not empty
