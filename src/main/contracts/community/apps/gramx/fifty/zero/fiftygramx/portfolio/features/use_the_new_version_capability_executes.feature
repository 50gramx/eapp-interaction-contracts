# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Use the new version to work so I can use Portfolio.

  @EALC79013 @EAIV79035
  Scenario: Use the new version capability executes
    Given the Portfolio eApp is open
    When capability EALC79013 (Use the new version) is invoked
    Then EAIV79035 (SOP Decision) is not empty
