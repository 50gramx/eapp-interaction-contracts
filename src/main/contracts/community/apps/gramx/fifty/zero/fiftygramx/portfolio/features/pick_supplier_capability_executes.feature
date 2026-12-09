# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Supplier to work so I can use Portfolio.

  @EALC27394 @EAIV27353
  Scenario: Pick Supplier capability executes
    Given the Portfolio eApp is open
    When capability EALC27394 (Pick Supplier) is invoked
    Then EAIV27353 (Suppliers and contracts Id) is not empty
