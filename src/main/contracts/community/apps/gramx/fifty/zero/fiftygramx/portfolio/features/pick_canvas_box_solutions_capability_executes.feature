# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick canvas box solutions to work so I can use Portfolio.

  @EALC27145 @EAIV27146
  Scenario: Pick canvas box solutions capability executes
    Given the Portfolio eApp is open
    When capability EALC27145 (Pick canvas box solutions) is invoked
    Then EAIV27146 (Canvas Box Key) is not empty
