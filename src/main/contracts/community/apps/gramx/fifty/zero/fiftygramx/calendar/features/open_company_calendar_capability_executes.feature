# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Schedule
  # As a user, I want Open Company Calendar to work so I can use Schedule.

  @EALC62015 @EAIV62049
  Scenario: Open Company Calendar capability executes
    Given the Schedule eApp is open
    When capability EALC62015 (Open Company Calendar) is invoked
    Then EAIV62049 (Calendar Page Shown) is not empty
