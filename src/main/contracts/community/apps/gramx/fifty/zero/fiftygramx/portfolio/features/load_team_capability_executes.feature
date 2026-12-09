# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load team to work so I can use Portfolio.

  @EALC27574 @EAIV27050.uid @EAIV31005
  Scenario: Load team capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27574 (Load team) is invoked
    Then EAIV31005 (Team Answer) is not empty
