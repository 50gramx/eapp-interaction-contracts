# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Personas section Goals to work so I can use Portfolio.

  @EALC27285 @EAIV27259
  Scenario: Pick Personas section Goals capability executes
    Given the Portfolio eApp is open
    When capability EALC27285 (Pick Personas section Goals) is invoked
    Then EAIV27259 (Personas Section Key) is not empty
