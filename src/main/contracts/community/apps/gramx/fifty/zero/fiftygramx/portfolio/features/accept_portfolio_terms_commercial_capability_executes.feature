# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Accept Portfolio Terms Commercial to work so I can use Portfolio.

  @EALC27742 @EAIV27696 @EAIV27721
  Scenario: Accept Portfolio Terms Commercial capability executes
    Given EAIV27696 (New Company Id) is set to "test-value"
    When capability EALC27742 (Accept Portfolio Terms Commercial) is invoked
    Then EAIV27721 (Install Answer) is not empty
