# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Solution Vision Section to work so I can use Portfolio.

  @EALC27232 @EAIV27198 @EAIV27199 @EAIV27200 @EAIV27202 @EAIV27201 @EAIV27050.uid @EAIV27203 @EAIV27197
  Scenario: Save Solution Vision Section capability executes
    Given EAIV27198 (Solution Id) is set to "test-value"
    And EAIV27199 (Solution Section Key) is set to "test-value"
    And EAIV27200 (Solution Words) is set to "test-value"
    And EAIV27202 (Solution Label) is set to "test-value"
    And EAIV27201 (Solution Owner) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27203 (Solution Revision) is set to "test-value"
    When capability EALC27232 (Save Solution Vision Section) is invoked
    Then EAIV27197 (Solution Saved) is not empty
