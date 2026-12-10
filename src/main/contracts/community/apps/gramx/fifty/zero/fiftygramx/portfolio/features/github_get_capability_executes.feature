# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want GitHub Get to work so I can use Portfolio.

  @EALC28806 @EAIV27050.uid @EAIV28808
  Scenario: GitHub Get capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC28806 (GitHub Get) is invoked
    Then EAIV28808 (GitHub Answer) is not empty
