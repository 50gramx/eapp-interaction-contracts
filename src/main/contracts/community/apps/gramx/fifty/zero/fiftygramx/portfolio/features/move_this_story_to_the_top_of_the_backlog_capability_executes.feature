# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Move this story to the top of the backlog to work so I can use Portfolio.

  @EALC31321 @EAIV27010 @EAIV27526
  Scenario: Move this story to the top of the backlog capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    When capability EALC31321 (Move this story to the top of the backlog) is invoked
    Then EAIV27526 (Rank answer) is not empty
