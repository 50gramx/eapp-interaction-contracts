# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick TOWS strategies section How these strategies are used to work so I can use Portfolio.

  @EALC27516 @EAIV27483
  Scenario: Pick TOWS strategies section How these strategies are used capability executes
    Given the Portfolio eApp is open
    When capability EALC27516 (Pick TOWS strategies section How these strategies are used) is invoked
    Then EAIV27483 (TOWS strategies Section Key) is not empty
