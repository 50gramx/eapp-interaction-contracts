# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick TOWS strategies label Vision to work so I can use Portfolio.

  @EALC27517 @EAIV27486
  Scenario: Pick TOWS strategies label Vision capability executes
    Given the Portfolio eApp is open
    When capability EALC27517 (Pick TOWS strategies label Vision) is invoked
    Then EAIV27486 (TOWS strategies Label) is not empty
