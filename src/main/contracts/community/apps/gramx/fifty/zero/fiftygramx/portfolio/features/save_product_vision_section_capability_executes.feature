# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Product Vision section to work so I can use Portfolio.

  @EALC27278 @EAIV27239 @EAIV27240 @EAIV27241 @EAIV27243 @EAIV27242 @EAIV27050.uid @EAIV27244 @EAIV27238
  Scenario: Save Product Vision section capability executes
    Given EAIV27239 (Product Vision Id) is set to "test-value"
    And EAIV27240 (Product Vision Section Key) is set to "test-value"
    And EAIV27241 (Product Vision Words) is set to "test-value"
    And EAIV27243 (Product Vision Label) is set to "test-value"
    And EAIV27242 (Product Vision Owner) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27244 (Product Vision Revision) is set to "test-value"
    When capability EALC27278 (Save Product Vision section) is invoked
    Then EAIV27238 (Product Vision Saved) is not empty
