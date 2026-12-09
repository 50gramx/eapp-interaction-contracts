# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Reject Decision to work so I can use Portfolio.

  @EALC27629 @EAIV27010 @EAIV27050.uid @EAIV27597
  Scenario: Reject Decision capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27629 (Reject Decision) is invoked
    Then EAIV27597 (Runway Answer) is not empty
