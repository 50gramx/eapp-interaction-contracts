# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Settings to work so I can use Portfolio.

  @EALC27122 @EAIV27128 @EAIV27129 @EAIV27130 @EAIV27050.uid @EAIV27126
  Scenario: Save Settings capability executes
    Given EAIV27128 (Settings Name) is set to "test-value"
    And EAIV27129 (Settings Wip Limit) is set to "test-value"
    And EAIV27130 (Settings Revision) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27122 (Save Settings) is invoked
    Then EAIV27126 (Settings Answer) is not empty
