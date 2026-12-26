# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sign-in
  # As a user, I want Connect This Device to work so I can use Sign-in.

  @EALC31326 @EAIV31327
  Scenario: Connect This Device capability executes
    Given the Sign-in eApp is open
    When capability EALC31326 (Connect This Device) is invoked
    Then EAIV31327 (Device Account Answer) is not empty
