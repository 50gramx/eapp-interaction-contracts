# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick vision section why to work so I can use Portfolio.

  @EALC27127 @EAIV27138
  Scenario: Pick vision section why capability executes
    Given the Portfolio eApp is open
    When capability EALC27127 (Pick vision section why) is invoked
    Then EAIV27138 (Vision Section Key) is not empty
