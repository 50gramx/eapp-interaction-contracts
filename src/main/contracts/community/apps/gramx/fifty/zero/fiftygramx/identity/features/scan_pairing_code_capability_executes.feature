# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sign-in
  # As a user, I want Scan Pairing Code to work so I can use Sign-in.

  @EALC31013 @EAIV31065 @EAIV31067
  Scenario: Scan Pairing Code capability executes
    Given the Sign-in eApp is open
    When capability EALC31013 (Scan Pairing Code) is invoked
    Then EAIV31065 (Scan Answer) is not empty
    Then EAIV31067 (Typed Pair Code) is not empty
