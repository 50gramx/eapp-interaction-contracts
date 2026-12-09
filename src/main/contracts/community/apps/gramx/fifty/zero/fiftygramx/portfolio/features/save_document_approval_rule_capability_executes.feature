# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save document approval rule to work so I can use Portfolio.

  @EALC27570 @EAIV27050.uid @EAIV27570 @EAIV27571 @EAIV27572 @EAIV27559
  Scenario: Save document approval rule capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27570 (Settings Document Kind) is set to "test-value"
    And EAIV27571 (Settings Document Rule) is set to "test-value"
    And EAIV27572 (Settings Approvers) is set to "test-value"
    When capability EALC27570 (Save document approval rule) is invoked
    Then EAIV27559 (Document Set Answer) is not empty
