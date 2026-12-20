# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Raise Problem to work so I can use Portfolio.

  @EALC27654 @EAIV27050.uid @EAIV27649 @EAIV27628
  Scenario: Raise Problem capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27649 (Problem Statement) is set to "test-value"
    When capability EALC27654 (Raise Problem) is invoked
    Then EAIV27628 (Strategy Answer) is not empty
