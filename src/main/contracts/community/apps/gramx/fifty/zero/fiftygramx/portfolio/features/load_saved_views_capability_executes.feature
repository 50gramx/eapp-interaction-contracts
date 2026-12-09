# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load saved views to work so I can use Portfolio.

  @EALC27534 @EAIV27050.uid @EAIV27507
  Scenario: Load saved views capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27534 (Load saved views) is invoked
    Then EAIV27507 (Saved Views Answer) is not empty
