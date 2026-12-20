# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load discussions to work so I can use Portfolio.

  @EALC27575 @EAIV27050.uid @EAIV31008 @EAIV31007
  Scenario: Load discussions capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV31008 (Discussions Filter) is set to "test-value"
    When capability EALC27575 (Load discussions) is invoked
    Then EAIV31007 (Discussions Answer) is not empty
