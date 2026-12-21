# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Pay
  # As a user, I want Load Gateways and routing to work so I can use Pay.

  @EALC64374 @EAIV64228
  Scenario: Load Gateways and routing capability executes
    Given the Pay eApp is open
    When capability EALC64374 (Load Gateways and routing) is invoked
    Then EAIV64228 (Gateways and routing Answer) is not empty
