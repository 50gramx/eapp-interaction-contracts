# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Schedule
  # As a user, I want Answer Maybe to work so I can use Schedule.

  @EALC62033 @EAIV62072
  Scenario: Answer Maybe capability executes
    Given the Schedule eApp is open
    When capability EALC62033 (Answer Maybe) is invoked
    Then EAIV62072 (Answer Chosen) is not empty
