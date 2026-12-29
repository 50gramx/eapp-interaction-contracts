# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Calendar
  # As a user, I want Send Answer to work so I can use Calendar.

  @EALC62035 @EAIV62040.working_in @EAIV62065 @EAIV62072 @EAIV62074
  Scenario: Send Answer capability executes
    Given EAIV62040.working_in (EAIV62040.working_in) is set to "test-value"
    And EAIV62065 (Meeting Id) is set to "test-value"
    And EAIV62072 (Answer Chosen) is set to "test-value"
    When capability EALC62035 (Send Answer) is invoked
    Then EAIV62074 (Respond Answer) is not empty
