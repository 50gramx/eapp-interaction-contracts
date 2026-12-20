# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: My grams
  # As a user, I want Clear Focus to work so I can use My grams.

  @EALC17013 @EAIV17005 @EAIV17004
  Scenario: Clear Focus capability executes
    Given EAIV17005 (Selected Gram) is set to "test-value"
    When capability EALC17013 (Clear Focus) is invoked
    Then EAIV17004 (Gram Settings) is not empty
