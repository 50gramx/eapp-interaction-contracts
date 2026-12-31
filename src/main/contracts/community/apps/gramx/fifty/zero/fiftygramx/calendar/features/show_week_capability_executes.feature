# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Schedule
  # As a user, I want Show Week to work so I can use Schedule.

  @EALC62019 @EAIV62046
  Scenario: Show Week capability executes
    Given the Schedule eApp is open
    When capability EALC62019 (Show Week) is invoked
    Then EAIV62046 (View) is not empty
