# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Create company space to work so I can use Portfolio.

  @EALC27560 @EAIV27050.uid @EAIV27545 @EAIV27546 @EAIV27547 @EAIV27548 @EAIV27695 @EAIV27698 @EAIV27538
  Scenario: Create company space capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27545 (Space Name Text) is set to "hello from scenario test"
    And EAIV27546 (Space Key Text) is set to "hello from scenario test"
    And EAIV27547 (Space Country Text) is set to "hello from scenario test"
    And EAIV27548 (Space Team Size Text) is set to "hello from scenario test"
    When capability EALC27560 (Create company space) is invoked
    Then EAIV27695 (Company Create Result) is not empty
    Then EAIV27698 (Work In Result) is not empty
    Then EAIV27538 (Space Create Answer) is not empty
