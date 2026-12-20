# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Drafts to work so I can use Portfolio.

  @EALC27670 @EAIV27050.uid @EAIV27664
  Scenario: Load Drafts capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27670 (Load Drafts) is invoked
    Then EAIV27664 (Draft Answer) is not empty
