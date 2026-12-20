# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Release to work so I can use Portfolio.

  @EALC27101 @EAIV27094 @EAIV27095
  Scenario: Load Release capability executes
    Given EAIV27094 (Release Id) is set to "test-value"
    When capability EALC27101 (Load Release) is invoked
    Then EAIV27095 (Release Answer) is not empty
