# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick solution section interdeps to work so I can use Portfolio.

  @EALC27218 @EAIV27199
  Scenario: Pick solution section interdeps capability executes
    Given the Portfolio eApp is open
    When capability EALC27218 (Pick solution section interdeps) is invoked
    Then EAIV27199 (Solution Section Key) is not empty
