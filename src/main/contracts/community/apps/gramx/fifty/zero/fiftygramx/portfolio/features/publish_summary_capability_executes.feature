# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Publish Summary to work so I can use Portfolio.

  @EALC27639 @EAIV27010 @EAIV27050.uid @EAIV73205
  Scenario: Publish Summary capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27639 (Publish Summary) is invoked
    Then EAIV73205 (Ceremony Write Answer) is not empty
