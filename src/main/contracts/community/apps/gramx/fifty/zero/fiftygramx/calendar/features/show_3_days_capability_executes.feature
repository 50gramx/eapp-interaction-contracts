# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Calendar
  # As a user, I want Show 3 days to work so I can use Calendar.

  @EALC62018 @EAIV62046
  Scenario: Show 3 days capability executes
    Given the Calendar eApp is open
    When capability EALC62018 (Show 3 days) is invoked
    Then EAIV62046 (View) is not empty
