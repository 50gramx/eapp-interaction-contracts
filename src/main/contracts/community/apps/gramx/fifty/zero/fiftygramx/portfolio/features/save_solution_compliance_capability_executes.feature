# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Solution Compliance to work so I can use Portfolio.

  @EALC27262 @EAIV27198 @EAIV27230 @EAIV27231 @EAIV27232 @EAIV27050.uid @EAIV27219 @EAIV27218
  Scenario: Save Solution Compliance capability executes
    Given EAIV27198 (Solution Id) is set to "test-value"
    And EAIV27230 (Solution Compliance Id) is set to "test-value"
    And EAIV27231 (Solution Compliance Name) is set to "test-value"
    And EAIV27232 (Solution Compliance Evidence) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27219 (Solution Intent Revision) is set to "test-value"
    When capability EALC27262 (Save Solution Compliance) is invoked
    Then EAIV27218 (Solution Intent Saved) is not empty
