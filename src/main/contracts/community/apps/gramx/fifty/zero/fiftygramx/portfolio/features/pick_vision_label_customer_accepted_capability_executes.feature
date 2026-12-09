# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick vision label Customer accepted to work so I can use Portfolio.

  @EALC27138 @EAIV27141
  Scenario: Pick vision label Customer accepted capability executes
    Given the Portfolio eApp is open
    When capability EALC27138 (Pick vision label Customer accepted) is invoked
    Then EAIV27141 (Vision Label) is not empty
