# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open Add a supplier to work so I can use Portfolio.

  @EALC76113 @EAIV27360
  Scenario: Open Add a supplier capability executes
    Given the Portfolio eApp is open
    When capability EALC76113 (Open Add a supplier) is invoked
    Then EAIV27360 (Suppliers and contracts New Product) is not empty
