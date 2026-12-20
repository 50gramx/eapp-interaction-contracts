# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick TOWS strategies label Customer validated to work so I can use Portfolio.

  @EALC27522 @EAIV27486
  Scenario: Pick TOWS strategies label Customer validated capability executes
    Given the Portfolio eApp is open
    When capability EALC27522 (Pick TOWS strategies label Customer validated) is invoked
    Then EAIV27486 (TOWS strategies Label) is not empty
