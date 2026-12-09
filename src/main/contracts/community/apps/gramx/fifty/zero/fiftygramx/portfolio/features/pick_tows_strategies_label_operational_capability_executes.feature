# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick TOWS strategies label Operational to work so I can use Portfolio.

  @EALC27524 @EAIV27486
  Scenario: Pick TOWS strategies label Operational capability executes
    Given the Portfolio eApp is open
    When capability EALC27524 (Pick TOWS strategies label Operational) is invoked
    Then EAIV27486 (TOWS strategies Label) is not empty
