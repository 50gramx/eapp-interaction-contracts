# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick kind substitute to work so I can use Portfolio.

  @EALC27197 @EAIV27177
  Scenario: Pick kind substitute capability executes
    Given the Portfolio eApp is open
    When capability EALC27197 (Pick kind substitute) is invoked
    Then EAIV27177 (Competitor Kind) is not empty
