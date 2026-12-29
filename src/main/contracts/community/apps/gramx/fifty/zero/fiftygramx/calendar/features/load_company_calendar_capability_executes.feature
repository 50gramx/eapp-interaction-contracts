# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Calendar
  # As a user, I want Load Company Calendar to work so I can use Calendar.

  @EALC62012 @EAIV62040.working_in @EAIV62047 @EAIV62046 @EAIV62056.eamvt62089 @EAIV62056
  Scenario: Load Company Calendar capability executes
    Given EAIV62040.working_in (EAIV62040.working_in) is set to "test-value"
    And EAIV62047 (Day Shown) is set to "test-value"
    And EAIV62046 (View) is set to "test-value"
    And EAIV62056.eamvt62089 (EAIV62056.eamvt62089) is set to "test-value"
    When capability EALC62012 (Load Company Calendar) is invoked
    Then EAIV62056 (Company Calendar Answer) is not empty
