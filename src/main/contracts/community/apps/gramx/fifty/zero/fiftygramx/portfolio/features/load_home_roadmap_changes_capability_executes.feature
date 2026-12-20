# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Home Roadmap changes to work so I can use Portfolio.

  @EALC28822 @EAIV27050.uid @EAIV28858
  Scenario: Load Home Roadmap changes capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC28822 (Load Home Roadmap changes) is invoked
    Then EAIV28858 (Home Roadmap changes Answer) is not empty
