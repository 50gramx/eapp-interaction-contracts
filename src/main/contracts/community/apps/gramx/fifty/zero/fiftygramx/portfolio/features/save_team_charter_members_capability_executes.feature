# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Team charter Members to work so I can use Portfolio.

  @EALC27463 @EAIV27408 @EAIV27416 @EAIV27417 @EAIV27418 @EAIV27050.uid @EAIV27413 @EAIV27407
  Scenario: Save Team charter Members capability executes
    Given EAIV27408 (Team charter Id) is set to "test-value"
    And EAIV27416 (Team charter Members People (names)) is set to "test-value"
    And EAIV27417 (Team charter Members Agents (names)) is set to "test-value"
    And EAIV27418 (Team charter Members Owner) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27413 (Team charter Revision) is set to "test-value"
    When capability EALC27463 (Save Team charter Members) is invoked
    Then EAIV27407 (Team charter Saved) is not empty
