# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Empathy map section to work so I can use Portfolio.

  @EALC27317 @EAIV27276 @EAIV27277 @EAIV27278 @EAIV27280 @EAIV27279 @EAIV27050.uid @EAIV27281 @EAIV27275
  Scenario: Save Empathy map section capability executes
    Given EAIV27276 (Empathy map Id) is set to "test-value"
    And EAIV27277 (Empathy map Section Key) is set to "test-value"
    And EAIV27278 (Empathy map Words) is set to "test-value"
    And EAIV27280 (Empathy map Label) is set to "test-value"
    And EAIV27279 (Empathy map Owner) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27281 (Empathy map Revision) is set to "test-value"
    When capability EALC27317 (Save Empathy map section) is invoked
    Then EAIV27275 (Empathy map Saved) is not empty
