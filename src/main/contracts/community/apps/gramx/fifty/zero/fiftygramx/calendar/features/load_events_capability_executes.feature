# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Calendar
  # As a user, I want Load Events to work so I can use Calendar.

  @EALC62007 @EAIV62001 @EAIV62003
  Scenario: Load Events capability executes
    Given EAIV62001 (Calendar Span) is set to "test-value"
    When capability EALC62007 (Load Events) is invoked
    Then EAIV62003 (Events Answer) is not empty
