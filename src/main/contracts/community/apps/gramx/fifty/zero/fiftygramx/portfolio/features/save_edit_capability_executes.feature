# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Edit to work so I can use Portfolio.

  @EALC27080 @EAIV27010 @EAIV27054.eamvt27047 @EAIV27056 @EAIV27057 @EAIV27058 @EAIV73208 @EAIV27075
  Scenario: Save Edit capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27054.eamvt27047 (EAIV27054.eamvt27047) is set to "test-value"
    And EAIV27056 (Edit Title) is set to "test-value"
    And EAIV27057 (Edit Description) is set to "test-value"
    And EAIV27058 (Edit Estimate) is set to "test-value"
    And EAIV73208 (Edit Criteria) is set to "test-value"
    When capability EALC27080 (Save Edit) is invoked
    Then EAIV27075 (Change Answer) is not empty
