# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Calendar
  # As a user, I want Answer Card Maybe to work so I can use Calendar.

  @EALC62037 @EAIV62072
  Scenario: Answer Card Maybe capability executes
    Given the Calendar eApp is open
    When capability EALC62037 (Answer Card Maybe) is invoked
    Then EAIV62072 (Answer Chosen) is not empty
