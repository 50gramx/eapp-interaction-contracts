# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Business figures to work so I can use Portfolio.

  @EALC27373 @EAIV27331 @EAIV27050.uid @EAIV27327 @EAIV76139
  Scenario: Load Business figures capability executes
    Given EAIV27331 (Business figures Id) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27373 (Load Business figures) is invoked
    Then EAIV27327 (Business figures Vision) is not empty
    Then EAIV76139 (Figures Has Period) is not empty
