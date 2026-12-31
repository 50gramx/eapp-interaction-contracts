# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Schedule
  # As a user, I want Answer Card Maybe to work so I can use Schedule.

  @EALC62037 @EAIV62072
  Scenario: Answer Card Maybe capability executes
    Given the Schedule eApp is open
    When capability EALC62037 (Answer Card Maybe) is invoked
    Then EAIV62072 (Answer Chosen) is not empty
