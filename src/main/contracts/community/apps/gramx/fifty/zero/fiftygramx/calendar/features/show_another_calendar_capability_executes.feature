# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Calendar
  # As a user, I want Show Another Calendar to work so I can use Calendar.

  @EALC62040 @EAIV62044
  Scenario: Show Another Calendar capability executes
    Given the Calendar eApp is open
    When capability EALC62040 (Show Another Calendar) is invoked
    Then EAIV62044 (Work In Answer) is not empty
