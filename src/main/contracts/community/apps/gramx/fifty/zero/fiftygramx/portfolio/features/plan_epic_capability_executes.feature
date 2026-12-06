# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Plan Epic to work so I can use Portfolio.

  @EALC27030 @EAIV27010 @EAIV27041
  Scenario: Plan Epic capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    When capability EALC27030 (Plan Epic) is invoked
    Then EAIV27041 (Plan Answer) is not empty
