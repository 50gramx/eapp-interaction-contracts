# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Value streams The value stream map to work so I can use Portfolio.

  @EALC27480 @EAIV27425 @EAIV27433 @EAIV27434 @EAIV27435 @EAIV27436 @EAIV27050.uid @EAIV27430 @EAIV27424
  Scenario: Save Value streams The value stream map capability executes
    Given EAIV27425 (Value streams Id) is set to "test-value"
    And EAIV27433 (Value streams The value stream map Total work time (minutes)) is set to "test-value"
    And EAIV27434 (Value streams The value stream map Total wait time (minutes)) is set to "test-value"
    And EAIV27435 (Value streams The value stream map The slowest step) is set to "test-value"
    And EAIV27436 (Value streams The value stream map Owner) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27430 (Value streams Revision) is set to "test-value"
    When capability EALC27480 (Save Value streams The value stream map) is invoked
    Then EAIV27424 (Value streams Saved) is not empty
