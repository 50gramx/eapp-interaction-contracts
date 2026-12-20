# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Setup
  # As a user, I want Load Settings to work so I can use Setup.

  @EALC67106 @EAIV67109
  Scenario: Load Settings capability executes
    Given the Setup eApp is open
    When capability EALC67106 (Load Settings) is invoked
    Then EAIV67109 (Settings Keys) is not empty
