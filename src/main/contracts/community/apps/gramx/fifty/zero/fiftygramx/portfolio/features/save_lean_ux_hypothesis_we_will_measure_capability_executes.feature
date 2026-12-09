# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Lean UX hypothesis We will measure to work so I can use Portfolio.

  @EALC27427 @EAIV27372 @EAIV27380 @EAIV27381 @EAIV27382 @EAIV27383 @EAIV27050.uid @EAIV27377 @EAIV27371
  Scenario: Save Lean UX hypothesis We will measure capability executes
    Given EAIV27372 (Lean UX hypothesis Id) is set to "test-value"
    And EAIV27380 (Lean UX hypothesis We will measure What we will measure) is set to "test-value"
    And EAIV27381 (Lean UX hypothesis We will measure The figure it is bound to, and its source) is set to "test-value"
    And EAIV27382 (Lean UX hypothesis We will measure Days of the test) is set to "test-value"
    And EAIV27383 (Lean UX hypothesis We will measure Owner) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27377 (Lean UX hypothesis Revision) is set to "test-value"
    When capability EALC27427 (Save Lean UX hypothesis We will measure) is invoked
    Then EAIV27371 (Lean UX hypothesis Saved) is not empty
