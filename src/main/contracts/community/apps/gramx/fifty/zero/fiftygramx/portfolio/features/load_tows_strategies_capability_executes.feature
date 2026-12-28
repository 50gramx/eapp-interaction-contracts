# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load TOWS strategies to work so I can use Portfolio.

  @EALC27514 @EAIV27482 @EAIV27050.uid @EAIV27478 @EAIV76256
  Scenario: Load TOWS strategies capability executes
    Given EAIV27482 (TOWS strategies Id) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27514 (Load TOWS strategies) is invoked
    Then EAIV27478 (TOWS strategies Vision) is not empty
    Then EAIV76256 (TOWS Has Portfolio) is not empty
