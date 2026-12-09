# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick solution section context to work so I can use Portfolio.

  @EALC27215 @EAIV27199
  Scenario: Pick solution section context capability executes
    Given the Portfolio eApp is open
    When capability EALC27215 (Pick solution section context) is invoked
    Then EAIV27199 (Solution Section Key) is not empty
