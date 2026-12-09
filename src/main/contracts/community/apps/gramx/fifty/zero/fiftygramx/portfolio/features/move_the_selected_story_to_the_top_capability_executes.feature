# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Move the selected story to the top to work so I can use Portfolio.

  @EALC27539 @EAIV27516 @EAIV27526
  Scenario: Move the selected story to the top capability executes
    Given EAIV27516 (Selected item id) is set to "test-value"
    When capability EALC27539 (Move the selected story to the top) is invoked
    Then EAIV27526 (Rank answer) is not empty
