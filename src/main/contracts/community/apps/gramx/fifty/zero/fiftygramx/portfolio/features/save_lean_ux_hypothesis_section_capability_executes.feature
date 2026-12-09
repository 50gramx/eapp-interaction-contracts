# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Lean UX hypothesis section to work so I can use Portfolio.

  @EALC27426 @EAIV27372 @EAIV27373 @EAIV27374 @EAIV27376 @EAIV27375 @EAIV27050.uid @EAIV27377 @EAIV27371
  Scenario: Save Lean UX hypothesis section capability executes
    Given EAIV27372 (Lean UX hypothesis Id) is set to "test-value"
    And EAIV27373 (Lean UX hypothesis Section Key) is set to "test-value"
    And EAIV27374 (Lean UX hypothesis Words) is set to "test-value"
    And EAIV27376 (Lean UX hypothesis Label) is set to "test-value"
    And EAIV27375 (Lean UX hypothesis Owner) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27377 (Lean UX hypothesis Revision) is set to "test-value"
    When capability EALC27426 (Save Lean UX hypothesis section) is invoked
    Then EAIV27371 (Lean UX hypothesis Saved) is not empty
