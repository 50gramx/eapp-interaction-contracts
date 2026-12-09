# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Value streams section How a customer gets value, step by step to work so I can use Portfolio.

  @EALC27468 @EAIV27426
  Scenario: Pick Value streams section How a customer gets value, step by step capability executes
    Given the Portfolio eApp is open
    When capability EALC27468 (Pick Value streams section How a customer gets value, step by step) is invoked
    Then EAIV27426 (Value streams Section Key) is not empty
