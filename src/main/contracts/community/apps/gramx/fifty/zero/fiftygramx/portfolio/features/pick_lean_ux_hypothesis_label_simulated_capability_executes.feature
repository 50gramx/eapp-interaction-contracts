# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Lean UX hypothesis label Simulated to work so I can use Portfolio.

  @EALC27420 @EAIV27376
  Scenario: Pick Lean UX hypothesis label Simulated capability executes
    Given the Portfolio eApp is open
    When capability EALC27420 (Pick Lean UX hypothesis label Simulated) is invoked
    Then EAIV27376 (Lean UX hypothesis Label) is not empty
