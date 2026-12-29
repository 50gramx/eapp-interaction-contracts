# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Calendar
  # As a user, I want Answer Card Coming to work so I can use Calendar.

  @EALC62036 @EAIV62072
  Scenario: Answer Card Coming capability executes
    Given the Calendar eApp is open
    When capability EALC62036 (Answer Card Coming) is invoked
    Then EAIV62072 (Answer Chosen) is not empty
