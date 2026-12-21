# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Pay
  # As a user, I want Load Licences to work so I can use Pay.

  @EALC64298 @EAIV64211
  Scenario: Load Licences capability executes
    Given the Pay eApp is open
    When capability EALC64298 (Load Licences) is invoked
    Then EAIV64211 (Licences Answer) is not empty
