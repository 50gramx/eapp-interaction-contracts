# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Value streams to work so I can use Portfolio.

  @EALC27465 @EAIV27425 @EAIV27050.uid @EAIV27421 @EAIV76134
  Scenario: Load Value streams capability executes
    Given EAIV27425 (Value streams Id) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27465 (Load Value streams) is invoked
    Then EAIV27421 (Value streams Vision) is not empty
    Then EAIV76134 (Value Stream Is Open) is not empty
