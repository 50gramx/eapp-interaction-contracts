# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Personas section Features that serve them to work so I can use Portfolio.

  @EALC27289 @EAIV27259
  Scenario: Pick Personas section Features that serve them capability executes
    Given the Portfolio eApp is open
    When capability EALC27289 (Pick Personas section Features that serve them) is invoked
    Then EAIV27259 (Personas Section Key) is not empty
