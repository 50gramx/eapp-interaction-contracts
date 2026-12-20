# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Add Solution Constraint to work so I can use Portfolio.

  @EALC27251 @EAIV27198 @EAIV27214 @EAIV27213 @EAIV27050.uid @EAIV27212 @EAIV27207
  Scenario: Add Solution Constraint capability executes
    Given EAIV27198 (Solution Id) is set to "test-value"
    And EAIV27214 (Solution Constraint Text) is set to "hello from scenario test"
    And EAIV27213 (Solution Constraint Kind) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27212 (Solution Context Revision) is set to "hello from scenario test"
    When capability EALC27251 (Add Solution Constraint) is invoked
    Then EAIV27207 (Solution Context Saved) is not empty
