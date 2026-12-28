# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Product Vision to work so I can use Portfolio.

  @EALC27264 @EAIV27239 @EAIV27050.uid @EAIV27235 @EAIV76100
  Scenario: Load Product Vision capability executes
    Given EAIV27239 (Product Vision Id) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27264 (Load Product Vision) is invoked
    Then EAIV27235 (Product Vision Vision) is not empty
    Then EAIV76100 (Product Vision Has Positioning) is not empty
