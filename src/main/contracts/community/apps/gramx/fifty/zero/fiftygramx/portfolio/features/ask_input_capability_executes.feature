# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Ask Input to work so I can use Portfolio.

  @EALC27643 @EAIV27050.uid @EAIV27630 @EAIV27631 @EAIV27632 @EAIV27633 @EAIV27628
  Scenario: Ask Input capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27630 (Input Of) is set to "test-value"
    And EAIV27631 (Input Question) is set to "test-value"
    And EAIV27632 (Input Due) is set to "test-value"
    And EAIV27633 (Input Document) is set to "test-value"
    When capability EALC27643 (Ask Input) is invoked
    Then EAIV27628 (Strategy Answer) is not empty
