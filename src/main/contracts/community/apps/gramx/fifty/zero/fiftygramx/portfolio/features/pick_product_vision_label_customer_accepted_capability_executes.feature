# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Product Vision label Customer accepted to work so I can use Portfolio.

  @EALC27276 @EAIV27243
  Scenario: Pick Product Vision label Customer accepted capability executes
    Given the Portfolio eApp is open
    When capability EALC27276 (Pick Product Vision label Customer accepted) is invoked
    Then EAIV27243 (Product Vision Label) is not empty
