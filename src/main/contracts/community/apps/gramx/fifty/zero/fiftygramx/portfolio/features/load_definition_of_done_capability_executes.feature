# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Definition of Done to work so I can use Portfolio.

  @EALC27430 @EAIV27393 @EAIV27050.uid @EAIV27389
  Scenario: Load Definition of Done capability executes
    Given EAIV27393 (Definition of Done Id) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27430 (Load Definition of Done) is invoked
    Then EAIV27389 (Definition of Done Vision) is not empty
