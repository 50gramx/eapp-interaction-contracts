# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick canvas box resources to work so I can use Portfolio.

  @EALC27153 @EAIV27146
  Scenario: Pick canvas box resources capability executes
    Given the Portfolio eApp is open
    When capability EALC27153 (Pick canvas box resources) is invoked
    Then EAIV27146 (Canvas Box Key) is not empty
