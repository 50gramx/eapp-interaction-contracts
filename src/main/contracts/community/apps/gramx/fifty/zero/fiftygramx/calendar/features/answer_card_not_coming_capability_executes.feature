# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Schedule
  # As a user, I want Answer Card Not Coming to work so I can use Schedule.

  @EALC62038 @EAIV62072
  Scenario: Answer Card Not Coming capability executes
    Given the Schedule eApp is open
    When capability EALC62038 (Answer Card Not Coming) is invoked
    Then EAIV62072 (Answer Chosen) is not empty
