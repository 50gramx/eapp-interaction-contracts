# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load PI Board to work so I can use Portfolio.

  @EALC27606 @EAIV27010 @EAIV27582
  Scenario: Load PI Board capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    When capability EALC27606 (Load PI Board) is invoked
    Then EAIV27582 (PI Board Answer) is not empty
