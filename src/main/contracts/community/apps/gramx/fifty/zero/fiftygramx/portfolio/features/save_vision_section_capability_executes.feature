# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Vision Section to work so I can use Portfolio.

  @EALC27126 @EAIV27050.uid @EAIV27138 @EAIV27139 @EAIV27140 @EAIV27141 @EAIV27142 @EAIV27136
  Scenario: Save Vision Section capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27138 (Vision Section Key) is set to "test-value"
    And EAIV27139 (Vision Words) is set to "test-value"
    And EAIV27140 (Vision Owner) is set to "test-value"
    And EAIV27141 (Vision Label) is set to "test-value"
    And EAIV27142 (Vision Revision) is set to "test-value"
    When capability EALC27126 (Save Vision Section) is invoked
    Then EAIV27136 (Vision Answer) is not empty
