# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Calendar
  # As a user, I want Load Day to work so I can use Calendar.

  @EALC62004 @EAIV62001
  Scenario: Load Day capability executes
    Given the Calendar eApp is open
    When capability EALC62004 (Load Day) is invoked
    Then EAIV62001 (Calendar Span) is not empty
