# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Schedule
  # As a user, I want Open Meeting to work so I can use Schedule.

  @EALC62030 @EAIV62070
  Scenario: Open Meeting capability executes
    Given the Schedule eApp is open
    When capability EALC62030 (Open Meeting) is invoked
    Then EAIV62070 (Meeting State) is not empty
