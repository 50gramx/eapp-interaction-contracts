# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Add SWOT Entry to work so I can use Portfolio.

  @EALC27170 @EAIV27050.uid @EAIV27167 @EAIV27168 @EAIV27169 @EAIV27170 @EAIV27165
  Scenario: Add SWOT Entry capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27167 (SWOT Quadrant) is set to "test-value"
    And EAIV27168 (SWOT Statement) is set to "test-value"
    And EAIV27169 (SWOT Source) is set to "test-value"
    And EAIV27170 (SWOT Label) is set to "test-value"
    When capability EALC27170 (Add SWOT Entry) is invoked
    Then EAIV27165 (SWOT Entry Answer) is not empty
