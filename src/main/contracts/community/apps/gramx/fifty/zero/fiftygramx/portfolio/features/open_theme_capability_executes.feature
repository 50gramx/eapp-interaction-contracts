# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open Theme to work so I can use Portfolio.

  @EALC27159 @EAIV27152 @EAIV27150
  Scenario: Open Theme capability executes
    Given EAIV27152 (Theme Id) is set to "test-value"
    When capability EALC27159 (Open Theme) is invoked
    Then EAIV27150 (Theme Answer) is not empty
