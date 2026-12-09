# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Agent Run to work so I can use Portfolio.

  @EALC27632 @EAIV27010 @EAIV27050.uid @EAIV27610
  Scenario: Load Agent Run capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27632 (Load Agent Run) is invoked
    Then EAIV27610 (Run Answer) is not empty
