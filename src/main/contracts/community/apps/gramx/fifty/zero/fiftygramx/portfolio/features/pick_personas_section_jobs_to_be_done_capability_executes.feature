# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Personas section Jobs to be done to work so I can use Portfolio.

  @EALC27284 @EAIV27259
  Scenario: Pick Personas section Jobs to be done capability executes
    Given the Portfolio eApp is open
    When capability EALC27284 (Pick Personas section Jobs to be done) is invoked
    Then EAIV27259 (Personas Section Key) is not empty
