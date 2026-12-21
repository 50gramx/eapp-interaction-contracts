# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Pay
  # As a user, I want Load Terms to work so I can use Pay.

  @EALC64332 @EAIV64214
  Scenario: Load Terms capability executes
    Given the Pay eApp is open
    When capability EALC64332 (Load Terms) is invoked
    Then EAIV64214 (Terms Answer) is not empty
