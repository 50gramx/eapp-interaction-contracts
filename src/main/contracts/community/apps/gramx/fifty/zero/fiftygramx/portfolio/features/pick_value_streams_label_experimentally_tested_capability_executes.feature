# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Value streams label Experimentally tested to work so I can use Portfolio.

  @EALC27474 @EAIV27429
  Scenario: Pick Value streams label Experimentally tested capability executes
    Given the Portfolio eApp is open
    When capability EALC27474 (Pick Value streams label Experimentally tested) is invoked
    Then EAIV27429 (Value streams Label) is not empty
