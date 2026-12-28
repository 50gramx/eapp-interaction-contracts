# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Portfolio metrics to work so I can use Portfolio.

  @EALC27498 @EAIV27467 @EAIV27050.uid @EAIV27463 @EAIV76197
  Scenario: Load Portfolio metrics capability executes
    Given EAIV27467 (Portfolio metrics Id) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27498 (Load Portfolio metrics) is invoked
    Then EAIV27463 (Portfolio metrics Vision) is not empty
    Then EAIV76197 (Metrics Has Increment) is not empty
