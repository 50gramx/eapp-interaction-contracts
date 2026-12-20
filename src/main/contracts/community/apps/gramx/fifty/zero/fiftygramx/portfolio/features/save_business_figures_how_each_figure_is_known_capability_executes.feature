# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Business figures How each figure is known to work so I can use Portfolio.

  @EALC27389 @EAIV27331 @EAIV27339 @EAIV27340 @EAIV27341 @EAIV27342 @EAIV27343 @EAIV27050.uid @EAIV27336 @EAIV27330
  Scenario: Save Business figures How each figure is known capability executes
    Given EAIV27331 (Business figures Id) is set to "test-value"
    And EAIV27339 (Business figures How each figure is known Revenue: measured, entered or worked out) is set to "test-value"
    And EAIV27340 (Business figures How each figure is known Cost of work: measured (from receipts)) is set to "test-value"
    And EAIV27341 (Business figures How each figure is known Other cost: measured, entered or worked out) is set to "test-value"
    And EAIV27342 (Business figures How each figure is known People: measured, entered or worked out) is set to "test-value"
    And EAIV27343 (Business figures How each figure is known Owner) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27336 (Business figures Revision) is set to "test-value"
    When capability EALC27389 (Save Business figures How each figure is known) is invoked
    Then EAIV27330 (Business figures Saved) is not empty
