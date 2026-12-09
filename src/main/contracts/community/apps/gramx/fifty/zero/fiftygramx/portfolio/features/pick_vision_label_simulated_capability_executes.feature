# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick vision label Simulated to work so I can use Portfolio.

  @EALC27134 @EAIV27141
  Scenario: Pick vision label Simulated capability executes
    Given the Portfolio eApp is open
    When capability EALC27134 (Pick vision label Simulated) is invoked
    Then EAIV27141 (Vision Label) is not empty
