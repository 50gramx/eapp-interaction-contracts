# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Home Epics waiting for go / no-go to work so I can use Portfolio.

  @EALC28824 @EAIV27050.uid @EAIV28864
  Scenario: Load Home Epics waiting for go / no-go capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC28824 (Load Home Epics waiting for go / no-go) is invoked
    Then EAIV28864 (Home Epics waiting for go / no-go Answer) is not empty
