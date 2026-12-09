# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load PI Objectives to work so I can use Portfolio.

  @EALC27607 @EAIV27010 @EAIV27585
  Scenario: Load PI Objectives capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    When capability EALC27607 (Load PI Objectives) is invoked
    Then EAIV27585 (PI Objectives Answer) is not empty
