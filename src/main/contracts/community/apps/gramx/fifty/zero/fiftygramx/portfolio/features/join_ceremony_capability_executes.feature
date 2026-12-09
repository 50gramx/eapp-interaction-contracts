# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Join Ceremony to work so I can use Portfolio.

  @EALC27640 @EAIV27010 @EAIV27050.uid @EAIV27729
  Scenario: Join Ceremony capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27640 (Join Ceremony) is invoked
    Then EAIV27729 (Ceremony Room Answer) is not empty
