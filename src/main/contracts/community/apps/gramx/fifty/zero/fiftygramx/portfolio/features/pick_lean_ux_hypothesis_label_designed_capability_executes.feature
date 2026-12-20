# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Lean UX hypothesis label Designed to work so I can use Portfolio.

  @EALC27419 @EAIV27376
  Scenario: Pick Lean UX hypothesis label Designed capability executes
    Given the Portfolio eApp is open
    When capability EALC27419 (Pick Lean UX hypothesis label Designed) is invoked
    Then EAIV27376 (Lean UX hypothesis Label) is not empty
