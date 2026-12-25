# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Document Approvals to work so I can use Portfolio.

  @EALC73247 @EAIV27050.uid @EAIV73216 @EAIV73215
  Scenario: Load Document Approvals capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV73216 (Document Approvals Kind) is set to "test-value"
    When capability EALC73247 (Load Document Approvals) is invoked
    Then EAIV73215 (Document Approvals Answer) is not empty
