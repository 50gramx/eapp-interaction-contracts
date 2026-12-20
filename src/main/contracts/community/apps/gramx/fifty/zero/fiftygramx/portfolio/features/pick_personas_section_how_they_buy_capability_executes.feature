# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Personas section How they buy to work so I can use Portfolio.

  @EALC27288 @EAIV27259
  Scenario: Pick Personas section How they buy capability executes
    Given the Portfolio eApp is open
    When capability EALC27288 (Pick Personas section How they buy) is invoked
    Then EAIV27259 (Personas Section Key) is not empty
