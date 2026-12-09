# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Suppliers and contracts label Vision to work so I can use Portfolio.

  @EALC27397 @EAIV27357
  Scenario: Pick Suppliers and contracts label Vision capability executes
    Given the Portfolio eApp is open
    When capability EALC27397 (Pick Suppliers and contracts label Vision) is invoked
    Then EAIV27357 (Suppliers and contracts Label) is not empty
