# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick momentum flat to work so I can use Portfolio.

  @EALC27199 @EAIV27181
  Scenario: Pick momentum flat capability executes
    Given the Portfolio eApp is open
    When capability EALC27199 (Pick momentum flat) is invoked
    Then EAIV27181 (Competitor Momentum) is not empty
