# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Check Evo's Summary to work so I can use Portfolio.

  @EALC28623 @EAIV27010 @EAIV27050.uid @EAIV27613
  Scenario: Check Evo's Summary capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC28623 (Check Evo's Summary) is invoked
    Then EAIV27613 (Ceremony Answer) is not empty
