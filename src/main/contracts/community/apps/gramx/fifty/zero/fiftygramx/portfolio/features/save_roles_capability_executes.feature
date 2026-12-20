# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save roles to work so I can use Portfolio.

  @EALC27553 @EAIV27050.uid @EAIV27536 @EAIV27535 @EAIV27534
  Scenario: Save roles capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27536 (Roles Person Text) is set to "hello from scenario test"
    And EAIV27535 (Roles Text) is set to "hello from scenario test"
    When capability EALC27553 (Save roles) is invoked
    Then EAIV27534 (Role Set Answer) is not empty
