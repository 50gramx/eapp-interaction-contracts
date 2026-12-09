# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Create company space to work so I can use Portfolio.

  @EALC27560 @EAIV27696 @EAIV27695 @EAIV27698 @EAIV27721 @EAIV27723
  Scenario: Create company space capability executes
    Given EAIV27696 (New Company Id) is set to "test-value"
    When capability EALC27560 (Create company space) is invoked
    Then EAIV27695 (Company Create Result) is not empty
    Then EAIV27698 (Work In Result) is not empty
    Then EAIV27721 (Install Answer) is not empty
    Then EAIV27723 (Portfolio Ready) is not empty
