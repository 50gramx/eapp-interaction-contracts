# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Give It To Me to work so I can use Portfolio.

  @EALC27083 @EAIV27010 @EAIV27050.uid @EAIV27071 @EAIV27046
  Scenario: Give It To Me capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27071 (Why The Owner Changes) is set to "test-value"
    And EAIV27046 (Last Error) is set to "test-value"
    When capability EALC27083 (Give It To Me) is invoked
    Then the capability completes without error
