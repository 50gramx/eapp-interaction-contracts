# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Share With Cost to work so I can use Portfolio.

  @EALC27117 @EAIV27010 @EAIV27114 @EAIV27115 @EAIV27050.uid @EAIV27117
  Scenario: Share With Cost capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27114 (Share Audience) is set to "test-value"
    And EAIV27115 (Share Expires) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27117 (Share With Cost) is invoked
    Then EAIV27117 (Share Answer) is not empty
