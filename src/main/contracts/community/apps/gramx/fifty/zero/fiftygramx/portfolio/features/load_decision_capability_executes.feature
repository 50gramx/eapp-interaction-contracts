# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Decision to work so I can use Portfolio.

  @EALC27621 @EAIV27010 @EAIV27597
  Scenario: Load Decision capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    When capability EALC27621 (Load Decision) is invoked
    Then EAIV27597 (Runway Answer) is not empty
