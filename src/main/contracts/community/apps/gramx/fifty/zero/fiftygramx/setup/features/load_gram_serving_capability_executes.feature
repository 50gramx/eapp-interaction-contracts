# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Setup
  # As a user, I want Load Gram Serving to work so I can use Setup.

  @EALC67101 @EAIV67102
  Scenario: Load Gram Serving capability executes
    Given the Setup eApp is open
    When capability EALC67101 (Load Gram Serving) is invoked
    Then EAIV67102 (Gram Serving Answer) is not empty
