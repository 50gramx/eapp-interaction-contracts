# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Calendar
  # As a user, I want Load My Calendar to work so I can use Calendar.

  @EALC62011 @EAIV62040.working_in @EAIV62047 @EAIV62046 @EAIV62051.eamvt62089 @EAIV62051
  Scenario: Load My Calendar capability executes
    Given EAIV62040.working_in (EAIV62040.working_in) is set to "test-value"
    And EAIV62047 (Day Shown) is set to "test-value"
    And EAIV62046 (View) is set to "test-value"
    And EAIV62051.eamvt62089 (EAIV62051.eamvt62089) is set to "test-value"
    When capability EALC62011 (Load My Calendar) is invoked
    Then EAIV62051 (My Calendar Answer) is not empty
