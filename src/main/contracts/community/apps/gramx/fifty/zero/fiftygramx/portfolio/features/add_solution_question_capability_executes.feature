# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Add Solution Question to work so I can use Portfolio.

  @EALC27254 @EAIV27198 @EAIV27220 @EAIV27050.uid @EAIV27219 @EAIV27218
  Scenario: Add Solution Question capability executes
    Given EAIV27198 (Solution Id) is set to "test-value"
    And EAIV27220 (Solution Question Text) is set to "hello from scenario test"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27219 (Solution Intent Revision) is set to "test-value"
    When capability EALC27254 (Add Solution Question) is invoked
    Then EAIV27218 (Solution Intent Saved) is not empty
