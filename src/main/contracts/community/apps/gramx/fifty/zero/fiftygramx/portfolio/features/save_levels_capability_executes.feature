# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save levels to work so I can use Portfolio.

  @EALC27568 @EAIV27050.uid @EAIV27566 @EAIV27567 @EAIV27555
  Scenario: Save levels capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27566 (Settings Levels On) is set to "test-value"
    And EAIV27567 (Settings Levels Mode) is set to "test-value"
    When capability EALC27568 (Save levels) is invoked
    Then EAIV27555 (Levels Set Answer) is not empty
