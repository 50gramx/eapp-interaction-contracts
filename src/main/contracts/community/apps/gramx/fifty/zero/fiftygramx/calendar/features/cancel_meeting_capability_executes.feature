# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Schedule
  # As a user, I want Cancel Meeting to work so I can use Schedule.

  @EALC62039 @EAIV62040.working_in @EAIV62065 @EAIV62076
  Scenario: Cancel Meeting capability executes
    Given EAIV62040.working_in (EAIV62040.working_in) is set to "test-value"
    And EAIV62065 (Meeting Id) is set to "test-value"
    When capability EALC62039 (Cancel Meeting) is invoked
    Then EAIV62076 (Cancel Answer) is not empty
