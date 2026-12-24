# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Read saved rules again to work so I can use Portfolio.

  @EALC73231 @EAIV27050.uid @EAIV27552
  Scenario: Read saved rules again capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC73231 (Read saved rules again) is invoked
    Then EAIV27552 (General Answer) is not empty
