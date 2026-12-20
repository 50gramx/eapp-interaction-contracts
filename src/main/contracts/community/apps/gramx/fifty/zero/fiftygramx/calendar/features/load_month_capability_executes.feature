# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Calendar
  # As a user, I want Load Month to work so I can use Calendar.

  @EALC62006 @EAIV62001
  Scenario: Load Month capability executes
    Given the Calendar eApp is open
    When capability EALC62006 (Load Month) is invoked
    Then EAIV62001 (Calendar Span) is not empty
