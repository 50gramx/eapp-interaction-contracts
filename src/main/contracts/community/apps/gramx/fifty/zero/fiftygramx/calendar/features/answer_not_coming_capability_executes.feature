# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Calendar
  # As a user, I want Answer Not Coming to work so I can use Calendar.

  @EALC62034 @EAIV62072
  Scenario: Answer Not Coming capability executes
    Given the Calendar eApp is open
    When capability EALC62034 (Answer Not Coming) is invoked
    Then EAIV62072 (Answer Chosen) is not empty
