# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Drop Draft to work so I can use Portfolio.

  @EALC27674 @EAIV27010 @EAIV27050.uid @EAIV27664
  Scenario: Drop Draft capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27674 (Drop Draft) is invoked
    Then EAIV27664 (Draft Answer) is not empty
