# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick canvas box cost_structure to work so I can use Portfolio.

  @EALC27154 @EAIV27146
  Scenario: Pick canvas box cost_structure capability executes
    Given the Portfolio eApp is open
    When capability EALC27154 (Pick canvas box cost_structure) is invoked
    Then EAIV27146 (Canvas Box Key) is not empty
