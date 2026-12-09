# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Suppliers and contracts label Customer accepted to work so I can use Portfolio.

  @EALC27403 @EAIV27357
  Scenario: Pick Suppliers and contracts label Customer accepted capability executes
    Given the Portfolio eApp is open
    When capability EALC27403 (Pick Suppliers and contracts label Customer accepted) is invoked
    Then EAIV27357 (Suppliers and contracts Label) is not empty
