# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Home Runway behind features to work so I can use Portfolio.

  @EALC28827 @EAIV27050.uid @EAIV28873
  Scenario: Load Home Runway behind features capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC28827 (Load Home Runway behind features) is invoked
    Then EAIV28873 (Home Runway behind features Answer) is not empty
