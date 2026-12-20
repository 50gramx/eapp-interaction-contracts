# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Filter epic to work so I can use Portfolio.

  @EALC27593 @EAIV27513
  Scenario: Filter epic capability executes
    Given the Portfolio eApp is open
    When capability EALC27593 (Filter epic) is invoked
    Then EAIV27513 (Search query) is not empty
