# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Calendar
  # As a user, I want Open Company Calendar to work so I can use Calendar.

  @EALC62015 @EAIV62049
  Scenario: Open Company Calendar capability executes
    Given the Calendar eApp is open
    When capability EALC62015 (Open Company Calendar) is invoked
    Then EAIV62049 (Calendar Page Shown) is not empty
