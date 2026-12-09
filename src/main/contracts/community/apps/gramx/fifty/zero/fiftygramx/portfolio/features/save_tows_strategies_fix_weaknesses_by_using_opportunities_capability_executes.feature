# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save TOWS strategies Fix weaknesses by using opportunities to work so I can use Portfolio.

  @EALC27527 @EAIV27482 @EAIV27491 @EAIV27492 @EAIV27493 @EAIV27050.uid @EAIV27487 @EAIV27481
  Scenario: Save TOWS strategies Fix weaknesses by using opportunities capability executes
    Given EAIV27482 (TOWS strategies Id) is set to "test-value"
    And EAIV27491 (TOWS strategies Fix weaknesses by using opportunities Epic (the epic that carries it)) is set to "test-value"
    And EAIV27492 (TOWS strategies Fix weaknesses by using opportunities Epic name (worked out)) is set to "test-value"
    And EAIV27493 (TOWS strategies Fix weaknesses by using opportunities Owner) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27487 (TOWS strategies Revision) is set to "test-value"
    When capability EALC27527 (Save TOWS strategies Fix weaknesses by using opportunities) is invoked
    Then EAIV27481 (TOWS strategies Saved) is not empty
