# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Setup
  # As a user, I want Select Gram to work so I can use Setup.

  @EALC67102 @EAIV67103
  Scenario: Select Gram capability executes
    Given the Setup eApp is open
    When capability EALC67102 (Select Gram) is invoked
    Then EAIV67103 (Chosen Gram) is not empty
