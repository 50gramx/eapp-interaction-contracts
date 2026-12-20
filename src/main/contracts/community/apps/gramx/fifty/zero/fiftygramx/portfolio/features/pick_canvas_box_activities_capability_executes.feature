# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick canvas box activities to work so I can use Portfolio.

  @EALC27152 @EAIV27146
  Scenario: Pick canvas box activities capability executes
    Given the Portfolio eApp is open
    When capability EALC27152 (Pick canvas box activities) is invoked
    Then EAIV27146 (Canvas Box Key) is not empty
