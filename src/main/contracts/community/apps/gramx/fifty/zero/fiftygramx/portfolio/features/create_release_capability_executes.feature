# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Create Release to work so I can use Portfolio.

  @EALC27104 @EAIV27098 @EAIV27099 @EAIV27100 @EAIV27101 @EAIV27102 @EAIV27095
  Scenario: Create Release capability executes
    Given EAIV27098 (Release Title) is set to "test-value"
    And EAIV27099 (Release Date) is set to "test-value"
    And EAIV27100 (Release Stories) is set to "test-value"
    And EAIV27101 (Release Checklist) is set to "test-value"
    And EAIV27102 (Release Decider) is set to "test-value"
    When capability EALC27104 (Create Release) is invoked
    Then EAIV27095 (Release Answer) is not empty
