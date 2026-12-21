# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Pay
  # As a user, I want Open row of Statements to work so I can use Pay.

  @EALC64379 @EAIV64890
  Scenario: Open row of Statements capability executes
    Given the Pay eApp is open
    When capability EALC64379 (Open row of Statements) is invoked
    Then EAIV64890 (Selected Id) is not empty
