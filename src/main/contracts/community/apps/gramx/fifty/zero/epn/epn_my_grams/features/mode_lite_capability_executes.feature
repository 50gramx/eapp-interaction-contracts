# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: My grams
  # As a user, I want Mode Lite to work so I can use My grams.

  @EALC17011 @EAIV17005 @EAIV17004
  Scenario: Mode Lite capability executes
    Given EAIV17005 (Selected Gram) is set to "test-value"
    When capability EALC17011 (Mode Lite) is invoked
    Then EAIV17004 (Gram Settings) is not empty
