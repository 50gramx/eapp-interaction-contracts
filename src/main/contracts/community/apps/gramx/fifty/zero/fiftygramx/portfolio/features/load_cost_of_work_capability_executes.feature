# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load cost of work to work so I can use Portfolio.

  @EALC27573 @EAIV27050.uid @EAIV31003
  Scenario: Load cost of work capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27573 (Load cost of work) is invoked
    Then EAIV31003 (Cost Answer) is not empty
