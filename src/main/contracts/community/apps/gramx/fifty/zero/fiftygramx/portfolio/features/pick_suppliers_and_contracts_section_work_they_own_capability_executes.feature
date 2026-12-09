# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Suppliers and contracts section Work they own to work so I can use Portfolio.

  @EALC27395 @EAIV27354
  Scenario: Pick Suppliers and contracts section Work they own capability executes
    Given the Portfolio eApp is open
    When capability EALC27395 (Pick Suppliers and contracts section Work they own) is invoked
    Then EAIV27354 (Suppliers and contracts Section Key) is not empty
