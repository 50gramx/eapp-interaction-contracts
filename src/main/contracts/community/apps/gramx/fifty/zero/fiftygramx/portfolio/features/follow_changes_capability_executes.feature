# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Follow Changes to work so I can use Portfolio.

  @EALC27901 @EAIV27904 @EAIV27050.uid @EAIV27905
  Scenario: Follow Changes capability executes
    Given EAIV27904 (Living Artifact) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27901 (Follow Changes) is invoked
    Then EAIV27905 (Living Follow Answer) is not empty
