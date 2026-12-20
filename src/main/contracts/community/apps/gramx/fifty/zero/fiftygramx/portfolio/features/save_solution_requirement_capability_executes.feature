# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Solution Requirement to work so I can use Portfolio.

  @EALC27260 @EAIV27198 @EAIV27223 @EAIV27224 @EAIV27225 @EAIV27226 @EAIV27227 @EAIV27228 @EAIV27229 @EAIV27050.uid @EAIV27219 @EAIV27218
  Scenario: Save Solution Requirement capability executes
    Given EAIV27198 (Solution Id) is set to "test-value"
    And EAIV27223 (Solution Requirement Id) is set to "test-value"
    And EAIV27224 (Solution Requirement Name) is set to "test-value"
    And EAIV27225 (Solution Requirement Measure) is set to "test-value"
    And EAIV27226 (Solution Requirement Direction) is set to "test-value"
    And EAIV27227 (Solution Requirement Target) is set to "test-value"
    And EAIV27228 (Solution Requirement Current) is set to "test-value"
    And EAIV27229 (Solution Requirement Test) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27219 (Solution Intent Revision) is set to "test-value"
    When capability EALC27260 (Save Solution Requirement) is invoked
    Then EAIV27218 (Solution Intent Saved) is not empty
