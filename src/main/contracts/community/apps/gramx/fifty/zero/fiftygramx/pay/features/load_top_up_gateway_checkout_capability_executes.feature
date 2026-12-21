# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Pay
  # As a user, I want Load Top up: gateway checkout to work so I can use Pay.

  @EALC64349 @EAIV64219
  Scenario: Load Top up: gateway checkout capability executes
    Given the Pay eApp is open
    When capability EALC64349 (Load Top up: gateway checkout) is invoked
    Then EAIV64219 (Top up: gateway checkout Answer) is not empty
