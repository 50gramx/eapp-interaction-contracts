# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Remove Need to work so I can use Portfolio.

  @EALC27627 @EAIV27010 @EAIV27050.uid @EAIV27604 @EAIV27597
  Scenario: Remove Need capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27604 (Need Enabler) is set to "test-value"
    When capability EALC27627 (Remove Need) is invoked
    Then EAIV27597 (Runway Answer) is not empty
