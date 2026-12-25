# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open Add a value stream to work so I can use Portfolio.

  @EALC73290 @EAIV27432
  Scenario: Open Add a value stream capability executes
    Given the Portfolio eApp is open
    When capability EALC73290 (Open Add a value stream) is invoked
    Then EAIV27432 (Value streams New Product) is not empty
