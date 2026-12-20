# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Record Solution Decision to work so I can use Portfolio.

  @EALC27256 @EAIV27198 @EAIV27221 @EAIV27222 @EAIV27050.uid @EAIV27219 @EAIV27218
  Scenario: Record Solution Decision capability executes
    Given EAIV27198 (Solution Id) is set to "test-value"
    And EAIV27221 (Solution Question Id) is set to "test-value"
    And EAIV27222 (Solution Decision Text) is set to "hello from scenario test"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27219 (Solution Intent Revision) is set to "test-value"
    When capability EALC27256 (Record Solution Decision) is invoked
    Then EAIV27218 (Solution Intent Saved) is not empty
