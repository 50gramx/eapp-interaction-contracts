# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Schedule
  # As a user, I want Answer Coming to work so I can use Schedule.

  @EALC62032 @EAIV62072
  Scenario: Answer Coming capability executes
    Given the Schedule eApp is open
    When capability EALC62032 (Answer Coming) is invoked
    Then EAIV62072 (Answer Chosen) is not empty
