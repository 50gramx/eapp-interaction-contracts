# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load My Work to work so I can use Portfolio.

  @EALC27090 @EAIV27050.uid @EAIV73200 @EAIV27068
  Scenario: Load My Work capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV73200 (My Work Tab) is set to "test-value"
    When capability EALC27090 (Load My Work) is invoked
    Then EAIV27068 (My Work) is not empty
