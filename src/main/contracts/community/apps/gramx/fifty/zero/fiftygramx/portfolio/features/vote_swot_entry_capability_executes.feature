# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Vote SWOT Entry to work so I can use Portfolio.

  @EALC27171 @EAIV27050.uid @EAIV27171 @EAIV27165
  Scenario: Vote SWOT Entry capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27171 (SWOT Entry Id) is set to "test-value"
    When capability EALC27171 (Vote SWOT Entry) is invoked
    Then EAIV27165 (SWOT Entry Answer) is not empty
