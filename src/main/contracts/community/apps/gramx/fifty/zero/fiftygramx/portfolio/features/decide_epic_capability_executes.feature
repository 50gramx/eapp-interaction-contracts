# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Decide Epic to work so I can use Portfolio.

  @EALC27094 @EAIV27078 @EAIV27082 @EAIV27050.uid @EAIV27083 @EAIV27084
  Scenario: Decide Epic capability executes
    Given EAIV27078 (Epic Id) is set to "test-value"
    And EAIV27082 (Decision) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27083 (Reason) is set to "test-value"
    When capability EALC27094 (Decide Epic) is invoked
    Then EAIV27084 (Decide Answer) is not empty
