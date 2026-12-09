# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Lean UX hypothesis Verdict to work so I can use Portfolio.

  @EALC27428 @EAIV27372 @EAIV27384 @EAIV27385 @EAIV27386 @EAIV27050.uid @EAIV27377 @EAIV27371
  Scenario: Save Lean UX hypothesis Verdict capability executes
    Given EAIV27372 (Lean UX hypothesis Id) is set to "test-value"
    And EAIV27384 (Lean UX hypothesis Verdict State (testing, proved or disproved)) is set to "test-value"
    And EAIV27385 (Lean UX hypothesis Verdict Decision (keep going or change course)) is set to "test-value"
    And EAIV27386 (Lean UX hypothesis Verdict Owner) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27377 (Lean UX hypothesis Revision) is set to "test-value"
    When capability EALC27428 (Save Lean UX hypothesis Verdict) is invoked
    Then EAIV27371 (Lean UX hypothesis Saved) is not empty
