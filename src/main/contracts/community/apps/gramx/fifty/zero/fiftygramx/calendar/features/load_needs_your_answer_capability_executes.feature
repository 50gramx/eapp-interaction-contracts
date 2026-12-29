# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Calendar
  # As a user, I want Load Needs Your Answer to work so I can use Calendar.

  @EALC62013 @EAIV62040.working_in @EAIV62061.eamvt62089 @EAIV62061
  Scenario: Load Needs Your Answer capability executes
    Given EAIV62040.working_in (EAIV62040.working_in) is set to "test-value"
    And EAIV62061.eamvt62089 (EAIV62061.eamvt62089) is set to "test-value"
    When capability EALC62013 (Load Needs Your Answer) is invoked
    Then EAIV62061 (Needs Your Answer Answer) is not empty
