# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load backlog to work so I can use Portfolio.

  @EALC27530 @EAIV27501
  Scenario: Load backlog capability executes
    Given the Portfolio eApp is open
    When capability EALC27530 (Load backlog) is invoked
    Then EAIV27501 (Backlog) is not empty
