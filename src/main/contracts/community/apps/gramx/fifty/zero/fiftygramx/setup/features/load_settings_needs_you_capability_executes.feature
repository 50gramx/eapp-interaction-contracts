# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Setup
  # As a user, I want Load Settings Needs You to work so I can use Setup.

  @EALC67107 @EAIV67110
  Scenario: Load Settings Needs You capability executes
    Given the Setup eApp is open
    When capability EALC67107 (Load Settings Needs You) is invoked
    Then EAIV67110 (Settings Needs You) is not empty
