# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick vision section know to work so I can use Portfolio.

  @EALC27131 @EAIV27138
  Scenario: Pick vision section know capability executes
    Given the Portfolio eApp is open
    When capability EALC27131 (Pick vision section know) is invoked
    Then EAIV27138 (Vision Section Key) is not empty
