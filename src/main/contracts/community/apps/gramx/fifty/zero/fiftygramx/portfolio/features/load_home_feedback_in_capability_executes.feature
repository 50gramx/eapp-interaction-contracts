# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Home Feedback in to work so I can use Portfolio.

  @EALC28828 @EAIV27050.uid @EAIV28876
  Scenario: Load Home Feedback in capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC28828 (Load Home Feedback in) is invoked
    Then EAIV28876 (Home Feedback in Answer) is not empty
