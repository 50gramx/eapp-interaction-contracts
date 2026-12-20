# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save general settings to work so I can use Portfolio.

  @EALC27567 @EAIV27050.uid @EAIV27563 @EAIV27564 @EAIV27565 @EAIV27552
  Scenario: Save general settings capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27563 (Settings Name) is set to "test-value"
    And EAIV27564 (Settings Item Key) is set to "test-value"
    And EAIV27565 (Settings Country) is set to "test-value"
    When capability EALC27567 (Save general settings) is invoked
    Then EAIV27552 (General Answer) is not empty
