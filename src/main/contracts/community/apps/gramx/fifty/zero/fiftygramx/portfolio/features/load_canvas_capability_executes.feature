# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Canvas to work so I can use Portfolio.

  @EALC27140 @EAIV27143
  Scenario: Load Canvas capability executes
    Given the Portfolio eApp is open
    When capability EALC27140 (Load Canvas) is invoked
    Then EAIV27143 (Canvas Answer) is not empty
