# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick canvas box segments to work so I can use Portfolio.

  @EALC27146 @EAIV27146
  Scenario: Pick canvas box segments capability executes
    Given the Portfolio eApp is open
    When capability EALC27146 (Pick canvas box segments) is invoked
    Then EAIV27146 (Canvas Box Key) is not empty
