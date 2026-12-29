# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Calendar
  # As a user, I want Show Today to work so I can use Calendar.

  @EALC62022 @EAIV62047
  Scenario: Show Today capability executes
    Given the Calendar eApp is open
    When capability EALC62022 (Show Today) is invoked
    Then EAIV62047 (Day Shown) is not empty
