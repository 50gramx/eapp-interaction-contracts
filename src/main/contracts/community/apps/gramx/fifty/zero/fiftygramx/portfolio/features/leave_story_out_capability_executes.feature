# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Leave Story Out to work so I can use Portfolio.

  @EALC31304 @EAIV31316
  Scenario: Leave Story Out capability executes
    Given the Portfolio eApp is open
    When capability EALC31304 (Leave Story Out) is invoked
    Then EAIV31316 (Edit Leave Out) is not empty
