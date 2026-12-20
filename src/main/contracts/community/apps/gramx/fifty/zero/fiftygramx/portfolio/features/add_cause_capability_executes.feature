# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Add Cause to work so I can use Portfolio.

  @EALC27656 @EAIV27010 @EAIV27050.uid @EAIV27650 @EAIV27651 @EAIV27628
  Scenario: Add Cause capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27650 (Cause Category) is set to "test-value"
    And EAIV27651 (Cause Text) is set to "hello from scenario test"
    When capability EALC27656 (Add Cause) is invoked
    Then EAIV27628 (Strategy Answer) is not empty
