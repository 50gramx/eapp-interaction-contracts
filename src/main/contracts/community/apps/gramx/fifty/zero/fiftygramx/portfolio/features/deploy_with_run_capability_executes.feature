# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Deploy With Run to work so I can use Portfolio.

  @EALC27595 @EAIV27094 @EAIV27050.uid @EAIV27095
  Scenario: Deploy With Run capability executes
    Given EAIV27094 (Release Id) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27595 (Deploy With Run) is invoked
    Then EAIV27095 (Release Answer) is not empty
