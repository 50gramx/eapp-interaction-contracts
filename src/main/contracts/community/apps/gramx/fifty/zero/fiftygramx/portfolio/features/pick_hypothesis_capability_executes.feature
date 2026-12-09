# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Hypothesis to work so I can use Portfolio.

  @EALC27410 @EAIV27372
  Scenario: Pick Hypothesis capability executes
    Given the Portfolio eApp is open
    When capability EALC27410 (Pick Hypothesis) is invoked
    Then EAIV27372 (Lean UX hypothesis Id) is not empty
