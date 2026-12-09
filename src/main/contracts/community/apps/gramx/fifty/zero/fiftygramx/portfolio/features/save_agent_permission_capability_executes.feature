# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save agent permission to work so I can use Portfolio.

  @EALC27571 @EAIV27050.uid @EAIV27573 @EAIV27574 @EAIV27575 @EAIV27561
  Scenario: Save agent permission capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27573 (Settings Agent) is set to "test-value"
    And EAIV27574 (Settings Permission) is set to "test-value"
    And EAIV27575 (Settings Agent Level) is set to "test-value"
    When capability EALC27571 (Save agent permission) is invoked
    Then EAIV27561 (Agent Set Answer) is not empty
