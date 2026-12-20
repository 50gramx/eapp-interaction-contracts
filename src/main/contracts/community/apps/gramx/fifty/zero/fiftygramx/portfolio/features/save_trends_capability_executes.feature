# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Trends to work so I can use Portfolio.

  @EALC27652 @EAIV27050.uid @EAIV27643 @EAIV27628
  Scenario: Save Trends capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27643 (Market Trends) is set to "test-value"
    When capability EALC27652 (Save Trends) is invoked
    Then EAIV27628 (Strategy Answer) is not empty
