# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open Team charter to work so I can use Portfolio.

  @EALC27446 @EAIV27050.uid @EAIV27403
  Scenario: Open Team charter capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27446 (Open Team charter) is invoked
    Then EAIV27403 (Team List) is not empty
