# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick canvas box partners to work so I can use Portfolio.

  @EALC27151 @EAIV27146
  Scenario: Pick canvas box partners capability executes
    Given the Portfolio eApp is open
    When capability EALC27151 (Pick canvas box partners) is invoked
    Then EAIV27146 (Canvas Box Key) is not empty
