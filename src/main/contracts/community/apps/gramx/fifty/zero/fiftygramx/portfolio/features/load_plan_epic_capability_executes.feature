# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Plan Epic to work so I can use Portfolio.

  @EALC31003 @EAIV27010 @EAIV27041 @EAIV27074
  Scenario: Load Plan Epic capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    When capability EALC31003 (Load Plan Epic) is invoked
    Then EAIV27041 (Plan Answer) is not empty
    Then EAIV27074 (Proposals) is not empty
