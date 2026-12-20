# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Run search to work so I can use Portfolio.

  @EALC27532 @EAIV27513 @EAIV27050.uid @EAIV27505
  Scenario: Run search capability executes
    Given EAIV27513 (Search query) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27532 (Run search) is invoked
    Then EAIV27505 (Search Answer) is not empty
