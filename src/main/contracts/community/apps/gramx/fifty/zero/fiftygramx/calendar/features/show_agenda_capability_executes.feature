# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Calendar
  # As a user, I want Show Agenda to work so I can use Calendar.

  @EALC62021 @EAIV62046
  Scenario: Show Agenda capability executes
    Given the Calendar eApp is open
    When capability EALC62021 (Show Agenda) is invoked
    Then EAIV62046 (View) is not empty
