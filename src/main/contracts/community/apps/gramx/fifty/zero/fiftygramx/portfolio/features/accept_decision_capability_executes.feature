# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Accept Decision to work so I can use Portfolio.

  @EALC27628 @EAIV27010 @EAIV27050.uid @EAIV27597
  Scenario: Accept Decision capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27628 (Accept Decision) is invoked
    Then EAIV27597 (Runway Answer) is not empty
