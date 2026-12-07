# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Business Case to work so I can use Portfolio.

  @EALC27093 @EAIV27078 @EAIV27079
  Scenario: Load Business Case capability executes
    Given EAIV27078 (Epic Id) is set to "test-value"
    When capability EALC27093 (Load Business Case) is invoked
    Then EAIV27079 (Case Answer) is not empty
