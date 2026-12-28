# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Reports to work so I can use Portfolio.

  @EALC27631 @EAIV27050.uid @EAIV28881 @EAIV76016 @EAIV27607
  Scenario: Load Reports capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV28881 (Reports Product) is set to "test-value"
    And EAIV76016 (Reports Increment) is set to "test-value"
    When capability EALC27631 (Load Reports) is invoked
    Then EAIV27607 (Reports Answer) is not empty
