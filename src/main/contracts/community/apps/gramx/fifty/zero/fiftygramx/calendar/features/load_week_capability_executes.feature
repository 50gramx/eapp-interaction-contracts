# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Calendar
  # As a user, I want Load Week to work so I can use Calendar.

  @EALC62005 @EAIV62001
  Scenario: Load Week capability executes
    Given the Calendar eApp is open
    When capability EALC62005 (Load Week) is invoked
    Then EAIV62001 (Calendar Span) is not empty
