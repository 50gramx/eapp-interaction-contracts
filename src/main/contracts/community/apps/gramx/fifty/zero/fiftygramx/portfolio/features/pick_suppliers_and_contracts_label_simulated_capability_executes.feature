# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Suppliers and contracts label Simulated to work so I can use Portfolio.

  @EALC27399 @EAIV27357
  Scenario: Pick Suppliers and contracts label Simulated capability executes
    Given the Portfolio eApp is open
    When capability EALC27399 (Pick Suppliers and contracts label Simulated) is invoked
    Then EAIV27357 (Suppliers and contracts Label) is not empty
