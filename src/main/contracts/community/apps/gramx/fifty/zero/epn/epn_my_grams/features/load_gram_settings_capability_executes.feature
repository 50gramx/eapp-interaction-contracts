# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: My grams
  # As a user, I want Load Gram Settings to work so I can use My grams.

  @EALC17002 @EAIV17005 @EAIV17004
  Scenario: Load Gram Settings capability executes
    Given EAIV17005 (Selected Gram) is set to "test-value"
    When capability EALC17002 (Load Gram Settings) is invoked
    Then EAIV17004 (Gram Settings) is not empty
