# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Roadmap section to work so I can use Portfolio.

  @EALC27354 @EAIV27300 @EAIV27301 @EAIV27302 @EAIV27304 @EAIV27303 @EAIV27050.uid @EAIV27305 @EAIV27299
  Scenario: Save Roadmap section capability executes
    Given EAIV27300 (Roadmap Id) is set to "test-value"
    And EAIV27301 (Roadmap Section Key) is set to "test-value"
    And EAIV27302 (Roadmap Words) is set to "test-value"
    And EAIV27304 (Roadmap Label) is set to "test-value"
    And EAIV27303 (Roadmap Owner) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27305 (Roadmap Revision) is set to "test-value"
    When capability EALC27354 (Save Roadmap section) is invoked
    Then EAIV27299 (Roadmap Saved) is not empty
