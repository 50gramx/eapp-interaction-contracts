# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick vision section future to work so I can use Portfolio.

  @EALC27129 @EAIV27138
  Scenario: Pick vision section future capability executes
    Given the Portfolio eApp is open
    When capability EALC27129 (Pick vision section future) is invoked
    Then EAIV27138 (Vision Section Key) is not empty
