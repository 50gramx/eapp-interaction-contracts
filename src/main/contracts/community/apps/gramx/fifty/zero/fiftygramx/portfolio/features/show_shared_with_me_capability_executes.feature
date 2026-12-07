# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Show Shared With Me to work so I can use Portfolio.

  @EALC27118 @EAIV27118 @EAIV27120
  Scenario: Show Shared With Me capability executes
    Given EAIV27118 (Guest Email) is set to "test-value"
    When capability EALC27118 (Show Shared With Me) is invoked
    Then EAIV27120 (Guest Home Answer) is not empty
