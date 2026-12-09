# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Definition of Done Change to the Definition of Done to work so I can use Portfolio.

  @EALC27445 @EAIV27393 @EAIV27399 @EAIV27400 @EAIV27401 @EAIV27050.uid @EAIV27398 @EAIV27392
  Scenario: Save Definition of Done Change to the Definition of Done capability executes
    Given EAIV27393 (Definition of Done Id) is set to "test-value"
    And EAIV27399 (Definition of Done Change to the Definition of Done Why it changed) is set to "test-value"
    And EAIV27400 (Definition of Done Change to the Definition of Done Teams told (a number)) is set to "test-value"
    And EAIV27401 (Definition of Done Change to the Definition of Done Owner) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27398 (Definition of Done Revision) is set to "test-value"
    When capability EALC27445 (Save Definition of Done Change to the Definition of Done) is invoked
    Then EAIV27392 (Definition of Done Saved) is not empty
