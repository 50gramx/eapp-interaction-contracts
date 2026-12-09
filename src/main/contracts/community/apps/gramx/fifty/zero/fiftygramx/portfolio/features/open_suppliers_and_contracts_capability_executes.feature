# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open Suppliers and contracts to work so I can use Portfolio.

  @EALC27391 @EAIV27050.uid @EAIV27348
  Scenario: Open Suppliers and contracts capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27391 (Open Suppliers and contracts) is invoked
    Then EAIV27348 (Supplier List) is not empty
