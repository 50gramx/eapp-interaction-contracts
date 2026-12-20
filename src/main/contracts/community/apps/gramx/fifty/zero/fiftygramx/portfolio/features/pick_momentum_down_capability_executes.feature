# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick momentum down to work so I can use Portfolio.

  @EALC27200 @EAIV27181
  Scenario: Pick momentum down capability executes
    Given the Portfolio eApp is open
    When capability EALC27200 (Pick momentum down) is invoked
    Then EAIV27181 (Competitor Momentum) is not empty
