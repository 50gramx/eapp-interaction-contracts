# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want New Theme to work so I can use Portfolio.

  @EALC27020 @EAIV27023 @EAIV27024
  Scenario: New Theme capability executes
    Given the Portfolio eApp is open
    When capability EALC27020 (New Theme) is invoked
    Then EAIV27023 (New Parent Level) is not empty
    Then EAIV27024 (New Parent) is not empty
