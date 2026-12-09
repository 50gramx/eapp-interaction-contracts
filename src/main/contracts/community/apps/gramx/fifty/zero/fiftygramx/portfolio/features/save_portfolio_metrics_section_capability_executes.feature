# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Portfolio metrics section to work so I can use Portfolio.

  @EALC27511 @EAIV27467 @EAIV27468 @EAIV27469 @EAIV27471 @EAIV27470 @EAIV27050.uid @EAIV27472 @EAIV27466
  Scenario: Save Portfolio metrics section capability executes
    Given EAIV27467 (Portfolio metrics Id) is set to "test-value"
    And EAIV27468 (Portfolio metrics Section Key) is set to "test-value"
    And EAIV27469 (Portfolio metrics Words) is set to "test-value"
    And EAIV27471 (Portfolio metrics Label) is set to "test-value"
    And EAIV27470 (Portfolio metrics Owner) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27472 (Portfolio metrics Revision) is set to "test-value"
    When capability EALC27511 (Save Portfolio metrics section) is invoked
    Then EAIV27466 (Portfolio metrics Saved) is not empty
