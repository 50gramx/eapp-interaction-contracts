# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Add Value streams to work so I can use Portfolio.

  @EALC27466 @EAIV27431 @EAIV27432 @EAIV27050.uid @EAIV27424
  Scenario: Add Value streams capability executes
    Given EAIV27431 (Value streams New Name) is set to "test-value"
    And EAIV27432 (Value streams New Product) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27466 (Add Value streams) is invoked
    Then EAIV27424 (Value streams Saved) is not empty
