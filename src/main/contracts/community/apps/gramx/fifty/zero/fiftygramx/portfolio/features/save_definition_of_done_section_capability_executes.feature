# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Definition of Done section to work so I can use Portfolio.

  @EALC27444 @EAIV27393 @EAIV27394 @EAIV27395 @EAIV27397 @EAIV27396 @EAIV27050.uid @EAIV27398 @EAIV27392
  Scenario: Save Definition of Done section capability executes
    Given EAIV27393 (Definition of Done Id) is set to "test-value"
    And EAIV27394 (Definition of Done Section Key) is set to "test-value"
    And EAIV27395 (Definition of Done Words) is set to "test-value"
    And EAIV27397 (Definition of Done Label) is set to "test-value"
    And EAIV27396 (Definition of Done Owner) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27398 (Definition of Done Revision) is set to "test-value"
    When capability EALC27444 (Save Definition of Done section) is invoked
    Then EAIV27392 (Definition of Done Saved) is not empty
