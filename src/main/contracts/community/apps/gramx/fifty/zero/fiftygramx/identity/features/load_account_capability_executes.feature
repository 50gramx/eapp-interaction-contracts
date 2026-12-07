# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sign-in
  # As a user, I want Load Account to work so I can use Sign-in.

  @EALC31009 @EAIV31025
  Scenario: Load Account capability executes
    Given the Sign-in eApp is open
    When capability EALC31009 (Load Account) is invoked
    Then EAIV31025 (Account Record Answer) is not empty
