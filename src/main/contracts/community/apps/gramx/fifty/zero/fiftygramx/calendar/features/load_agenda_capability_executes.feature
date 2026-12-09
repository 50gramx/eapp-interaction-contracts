# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Calendar
  # As a user, I want Load Agenda to work so I can use Calendar.

  @EALC62003 @EAIV62001
  Scenario: Load Agenda capability executes
    Given the Calendar eApp is open
    When capability EALC62003 (Load Agenda) is invoked
    Then EAIV62001 (Calendar Span) is not empty
