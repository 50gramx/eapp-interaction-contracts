# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Create company space to work so I can use Portfolio.

  @EALC27560 @EAIV27695 @EAIV27698
  Scenario: Create company space capability executes
    Given the Portfolio eApp is open
    When capability EALC27560 (Create company space) is invoked
    Then EAIV27695 (Company Create Result) is not empty
    Then EAIV27698 (Work In Result) is not empty
