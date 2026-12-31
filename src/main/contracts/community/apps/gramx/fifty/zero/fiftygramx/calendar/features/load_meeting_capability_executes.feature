# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Schedule
  # As a user, I want Load Meeting to work so I can use Schedule.

  @EALC62031 @EAIV62040.working_in @EAIV62065 @EAIV62066 @EAIV62068 @EAIV62070
  Scenario: Load Meeting capability executes
    Given EAIV62040.working_in (EAIV62040.working_in) is set to "test-value"
    And EAIV62065 (Meeting Id) is set to "test-value"
    And EAIV62066 (Meeting Time Opened) is set to "test-value"
    When capability EALC62031 (Load Meeting) is invoked
    Then EAIV62068 (Meeting Answer) is not empty
    Then EAIV62070 (Meeting State) is not empty
