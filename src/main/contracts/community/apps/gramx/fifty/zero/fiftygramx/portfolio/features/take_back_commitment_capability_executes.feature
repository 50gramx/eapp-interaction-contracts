# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Take Back Commitment to work so I can use Portfolio.

  @EALC28906 @EAIV27010 @EAIV27050.uid @EAIV28940 @EAIV28939
  Scenario: Take Back Commitment capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV28940 (Take Back Why) is set to "test-value"
    When capability EALC28906 (Take Back Commitment) is invoked
    Then EAIV28939 (Take Back Answer) is not empty
