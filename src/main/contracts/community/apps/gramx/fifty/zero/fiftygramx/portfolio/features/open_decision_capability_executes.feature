# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open Decision to work so I can use Portfolio.

  @EALC27622 @EAIV27010
  Scenario: Open Decision capability executes
    Given the Portfolio eApp is open
    When capability EALC27622 (Open Decision) is invoked
    Then EAIV27010 (Current Item) is not empty
