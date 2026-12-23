# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load the picked person's roles to work so I can use Portfolio.

  @EALC73230 @EAIV27050.uid @EAIV27536 @EAIV73141
  Scenario: Load the picked person's roles capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27536 (Roles Person Text) is set to "hello from scenario test"
    When capability EALC73230 (Load the picked person's roles) is invoked
    Then EAIV73141 (Roles Loaded) is not empty
