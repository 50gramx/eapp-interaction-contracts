# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Suppliers and contracts to work so I can use Portfolio.

  @EALC27392 @EAIV27353 @EAIV27050.uid @EAIV27349 @EAIV76184
  Scenario: Load Suppliers and contracts capability executes
    Given EAIV27353 (Suppliers and contracts Id) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27392 (Load Suppliers and contracts) is invoked
    Then EAIV27349 (Suppliers and contracts Vision) is not empty
    Then EAIV76184 (Supplier Is Open) is not empty
