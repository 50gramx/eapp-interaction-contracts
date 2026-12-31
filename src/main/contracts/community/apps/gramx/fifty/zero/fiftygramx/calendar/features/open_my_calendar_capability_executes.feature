# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Schedule
  # As a user, I want Open My Calendar to work so I can use Schedule.

  @EALC62014 @EAIV62049
  Scenario: Open My Calendar capability executes
    Given the Schedule eApp is open
    When capability EALC62014 (Open My Calendar) is invoked
    Then EAIV62049 (Calendar Page Shown) is not empty
