# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Calendar
  # As a user, I want Open My Calendar to work so I can use Calendar.

  @EALC62014 @EAIV62049
  Scenario: Open My Calendar capability executes
    Given the Calendar eApp is open
    When capability EALC62014 (Open My Calendar) is invoked
    Then EAIV62049 (Calendar Page Shown) is not empty
