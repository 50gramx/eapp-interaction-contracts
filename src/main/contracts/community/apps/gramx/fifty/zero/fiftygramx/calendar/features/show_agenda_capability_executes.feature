# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Schedule
  # As a user, I want Show Agenda to work so I can use Schedule.

  @EALC62021 @EAIV62046
  Scenario: Show Agenda capability executes
    Given the Schedule eApp is open
    When capability EALC62021 (Show Agenda) is invoked
    Then EAIV62046 (View) is not empty
