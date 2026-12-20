# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Value streams label Customer accepted to work so I can use Portfolio.

  @EALC27477 @EAIV27429
  Scenario: Pick Value streams label Customer accepted capability executes
    Given the Portfolio eApp is open
    When capability EALC27477 (Pick Value streams label Customer accepted) is invoked
    Then EAIV27429 (Value streams Label) is not empty
