# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Value streams section to work so I can use Portfolio.

  @EALC27479 @EAIV27425 @EAIV27426 @EAIV27427 @EAIV27429 @EAIV27428 @EAIV27050.uid @EAIV27430 @EAIV27424
  Scenario: Save Value streams section capability executes
    Given EAIV27425 (Value streams Id) is set to "test-value"
    And EAIV27426 (Value streams Section Key) is set to "test-value"
    And EAIV27427 (Value streams Words) is set to "test-value"
    And EAIV27429 (Value streams Label) is set to "test-value"
    And EAIV27428 (Value streams Owner) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27430 (Value streams Revision) is set to "test-value"
    When capability EALC27479 (Save Value streams section) is invoked
    Then EAIV27424 (Value streams Saved) is not empty
