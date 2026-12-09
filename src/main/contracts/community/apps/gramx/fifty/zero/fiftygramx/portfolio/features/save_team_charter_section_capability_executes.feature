# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Team charter section to work so I can use Portfolio.

  @EALC27462 @EAIV27408 @EAIV27409 @EAIV27410 @EAIV27412 @EAIV27411 @EAIV27050.uid @EAIV27413 @EAIV27407
  Scenario: Save Team charter section capability executes
    Given EAIV27408 (Team charter Id) is set to "test-value"
    And EAIV27409 (Team charter Section Key) is set to "test-value"
    And EAIV27410 (Team charter Words) is set to "test-value"
    And EAIV27412 (Team charter Label) is set to "test-value"
    And EAIV27411 (Team charter Owner) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27413 (Team charter Revision) is set to "test-value"
    When capability EALC27462 (Save Team charter section) is invoked
    Then EAIV27407 (Team charter Saved) is not empty
