# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Value streams section Who builds it (teams, solutions, budget) to work so I can use Portfolio.

  @EALC27469 @EAIV27426
  Scenario: Pick Value streams section Who builds it (teams, solutions, budget) capability executes
    Given the Portfolio eApp is open
    When capability EALC27469 (Pick Value streams section Who builds it (teams, solutions, budget)) is invoked
    Then EAIV27426 (Value streams Section Key) is not empty
