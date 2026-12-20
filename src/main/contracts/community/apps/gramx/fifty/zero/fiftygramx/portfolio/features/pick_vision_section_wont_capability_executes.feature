# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick vision section wont to work so I can use Portfolio.

  @EALC27130 @EAIV27138
  Scenario: Pick vision section wont capability executes
    Given the Portfolio eApp is open
    When capability EALC27130 (Pick vision section wont) is invoked
    Then EAIV27138 (Vision Section Key) is not empty
