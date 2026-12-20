# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick vision section who to work so I can use Portfolio.

  @EALC27128 @EAIV27138
  Scenario: Pick vision section who capability executes
    Given the Portfolio eApp is open
    When capability EALC27128 (Pick vision section who) is invoked
    Then EAIV27138 (Vision Section Key) is not empty
