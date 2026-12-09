# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save search as view to work so I can use Portfolio.

  @EALC27533 @EAIV27050.uid @EAIV27514 @EAIV27513 @EAIV27509 @EAIV27514
  Scenario: Save search as view capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27514 (Saved view name) is set to "test-value"
    And EAIV27513 (Search query) is set to "test-value"
    When capability EALC27533 (Save search as view) is invoked
    Then EAIV27509 (View Answer) is not empty
    Then EAIV27514 (Saved view name) is not empty
