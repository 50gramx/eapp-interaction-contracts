# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Schedule
  # As a user, I want Show Day to work so I can use Schedule.

  @EALC62017 @EAIV62046
  Scenario: Show Day capability executes
    Given the Schedule eApp is open
    When capability EALC62017 (Show Day) is invoked
    Then EAIV62046 (View) is not empty
