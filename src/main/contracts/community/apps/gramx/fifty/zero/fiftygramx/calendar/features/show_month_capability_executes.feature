# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Calendar
  # As a user, I want Show Month to work so I can use Calendar.

  @EALC62020 @EAIV62046
  Scenario: Show Month capability executes
    Given the Calendar eApp is open
    When capability EALC62020 (Show Month) is invoked
    Then EAIV62046 (View) is not empty
