# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Kanban to work so I can use Portfolio.

  @EALC27091 @EAIV27076
  Scenario: Load Kanban capability executes
    Given the Portfolio eApp is open
    When capability EALC27091 (Load Kanban) is invoked
    Then EAIV27076 (Kanban Answer) is not empty
