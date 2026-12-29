# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Calendar
  # As a user, I want Load Settings to work so I can use Calendar.

  @EALC62051 @EAIV62040.working_in @EAIV62101
  Scenario: Load Settings capability executes
    Given EAIV62040.working_in (EAIV62040.working_in) is set to "test-value"
    When capability EALC62051 (Load Settings) is invoked
    Then EAIV62101 (Settings Answer) is not empty
