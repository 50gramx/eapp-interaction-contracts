# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save sign-in and security to work so I can use Portfolio.

  @EALC27569 @EAIV27050.uid @EAIV27568 @EAIV27569 @EAIV27557
  Scenario: Save sign-in and security capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27568 (Settings Sign In) is set to "test-value"
    And EAIV27569 (Settings Session Days) is set to "test-value"
    When capability EALC27569 (Save sign-in and security) is invoked
    Then EAIV27557 (Security Set Answer) is not empty
