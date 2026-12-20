# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: My grams
  # As a user, I want Select Gram to work so I can use My grams.

  @EALC17003 @EAIV17005
  Scenario: Select Gram capability executes
    Given the My grams eApp is open
    When capability EALC17003 (Select Gram) is invoked
    Then EAIV17005 (Selected Gram) is not empty
