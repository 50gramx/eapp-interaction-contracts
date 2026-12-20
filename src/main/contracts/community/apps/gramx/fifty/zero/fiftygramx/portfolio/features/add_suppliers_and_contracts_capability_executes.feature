# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Add Suppliers and contracts to work so I can use Portfolio.

  @EALC27393 @EAIV27359 @EAIV27360 @EAIV27050.uid @EAIV27352
  Scenario: Add Suppliers and contracts capability executes
    Given EAIV27359 (Suppliers and contracts New Name) is set to "test-value"
    And EAIV27360 (Suppliers and contracts New Product) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27393 (Add Suppliers and contracts) is invoked
    Then EAIV27352 (Suppliers and contracts Saved) is not empty
