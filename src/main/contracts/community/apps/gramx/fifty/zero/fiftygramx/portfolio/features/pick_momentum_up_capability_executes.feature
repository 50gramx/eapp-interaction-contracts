# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick momentum up to work so I can use Portfolio.

  @EALC27198 @EAIV27181
  Scenario: Pick momentum up capability executes
    Given the Portfolio eApp is open
    When capability EALC27198 (Pick momentum up) is invoked
    Then EAIV27181 (Competitor Momentum) is not empty
