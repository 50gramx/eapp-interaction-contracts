# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Suppliers and contracts label Designed to work so I can use Portfolio.

  @EALC27398 @EAIV27357
  Scenario: Pick Suppliers and contracts label Designed capability executes
    Given the Portfolio eApp is open
    When capability EALC27398 (Pick Suppliers and contracts label Designed) is invoked
    Then EAIV27357 (Suppliers and contracts Label) is not empty
