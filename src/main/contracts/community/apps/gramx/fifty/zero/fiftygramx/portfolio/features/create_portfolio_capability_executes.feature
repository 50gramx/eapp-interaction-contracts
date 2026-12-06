# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Create Portfolio to work so I can use Portfolio.

  @EALC27061 @EAIV27020 @EAIV27021 @EAIV27022 @EAIV27024 @EAIV27031 @EAIV27020 @EAIV27021 @EAIV27022 @EAIV27002 @EAIV27013
  Scenario: Create Portfolio capability executes
    Given EAIV27020 (New Title) is set to "test-value"
    And EAIV27021 (New Description) is set to "test-value"
    And EAIV27022 (New Estimate) is set to "test-value"
    And EAIV27024 (New Parent) is set to "test-value"
    When capability EALC27061 (Create Portfolio) is invoked
    Then EAIV27031 (New Item Answer) is not empty
    Then EAIV27020 (New Title) is not empty
    Then EAIV27021 (New Description) is not empty
    Then EAIV27022 (New Estimate) is not empty
    Then EAIV27002 (Themes) is not empty
    Then EAIV27013 (Children) is not empty
