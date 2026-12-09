# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Research log section to work so I can use Portfolio.

  @EALC27370 @EAIV27312 @EAIV27313 @EAIV27314 @EAIV27316 @EAIV27315 @EAIV27050.uid @EAIV27317 @EAIV27311
  Scenario: Save Research log section capability executes
    Given EAIV27312 (Research log Id) is set to "test-value"
    And EAIV27313 (Research log Section Key) is set to "test-value"
    And EAIV27314 (Research log Words) is set to "test-value"
    And EAIV27316 (Research log Label) is set to "test-value"
    And EAIV27315 (Research log Owner) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27317 (Research log Revision) is set to "test-value"
    When capability EALC27370 (Save Research log section) is invoked
    Then EAIV27311 (Research log Saved) is not empty
