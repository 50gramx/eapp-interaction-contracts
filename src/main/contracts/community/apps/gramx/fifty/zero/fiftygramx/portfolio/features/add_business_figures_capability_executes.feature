# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Add Business figures to work so I can use Portfolio.

  @EALC27374 @EAIV27337 @EAIV27338 @EAIV27050.uid @EAIV27330
  Scenario: Add Business figures capability executes
    Given EAIV27337 (Business figures New Name) is set to "test-value"
    And EAIV27338 (Business figures New Product) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27374 (Add Business figures) is invoked
    Then EAIV27330 (Business figures Saved) is not empty
