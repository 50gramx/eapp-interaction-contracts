# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Install Portfolio In Company to work so I can use Portfolio.

  @EALC27740 @EAIV27696 @EAIV27721 @EAIV27723
  Scenario: Install Portfolio In Company capability executes
    Given EAIV27696 (New Company Id) is set to "test-value"
    When capability EALC27740 (Install Portfolio In Company) is invoked
    Then EAIV27721 (Install Answer) is not empty
    Then EAIV27723 (Portfolio Ready) is not empty
