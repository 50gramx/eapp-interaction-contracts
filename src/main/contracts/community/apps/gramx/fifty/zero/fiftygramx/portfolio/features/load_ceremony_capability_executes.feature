# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Ceremony to work so I can use Portfolio.

  @EALC27636 @EAIV27010 @EAIV27050.uid @EAIV27613
  Scenario: Load Ceremony capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27636 (Load Ceremony) is invoked
    Then EAIV27613 (Ceremony Answer) is not empty
