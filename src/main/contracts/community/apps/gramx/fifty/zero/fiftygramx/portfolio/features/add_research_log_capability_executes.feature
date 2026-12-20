# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Add Research log to work so I can use Portfolio.

  @EALC27358 @EAIV27318 @EAIV27319 @EAIV27050.uid @EAIV27311
  Scenario: Add Research log capability executes
    Given EAIV27318 (Research log New Name) is set to "test-value"
    And EAIV27319 (Research log New Product) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27358 (Add Research log) is invoked
    Then EAIV27311 (Research log Saved) is not empty
