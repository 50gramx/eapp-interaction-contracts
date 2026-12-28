# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Research log to work so I can use Portfolio.

  @EALC27357 @EAIV27312 @EAIV27050.uid @EAIV27308 @EAIV76214
  Scenario: Load Research log capability executes
    Given EAIV27312 (Research log Id) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27357 (Load Research log) is invoked
    Then EAIV27308 (Research log Vision) is not empty
    Then EAIV76214 (Research Has Study) is not empty
