# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick improvement sprint to work so I can use Portfolio.

  @EALC73258 @EAIV27653
  Scenario: Pick improvement sprint capability executes
    Given the Portfolio eApp is open
    When capability EALC73258 (Pick improvement sprint) is invoked
    Then EAIV27653 (Improvement Sprint) is not empty
