# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Team charter to work so I can use Portfolio.

  @EALC27447 @EAIV27408 @EAIV27050.uid @EAIV27404
  Scenario: Load Team charter capability executes
    Given EAIV27408 (Team charter Id) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27447 (Load Team charter) is invoked
    Then EAIV27404 (Team charter Vision) is not empty
