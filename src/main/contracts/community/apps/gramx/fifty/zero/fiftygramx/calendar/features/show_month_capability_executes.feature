# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Schedule
  # As a user, I want Show Month to work so I can use Schedule.

  @EALC62020 @EAIV62046
  Scenario: Show Month capability executes
    Given the Schedule eApp is open
    When capability EALC62020 (Show Month) is invoked
    Then EAIV62046 (View) is not empty
