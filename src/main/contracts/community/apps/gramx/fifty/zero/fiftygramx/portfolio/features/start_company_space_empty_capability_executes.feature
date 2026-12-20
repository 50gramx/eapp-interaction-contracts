# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Start company space empty to work so I can use Portfolio.

  @EALC27564 @EAIV27050.uid @EAIV27546 @EAIV27544
  Scenario: Start company space empty capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27546 (Space Key Text) is set to "hello from scenario test"
    When capability EALC27564 (Start company space empty) is invoked
    Then EAIV27544 (Space Start Answer) is not empty
