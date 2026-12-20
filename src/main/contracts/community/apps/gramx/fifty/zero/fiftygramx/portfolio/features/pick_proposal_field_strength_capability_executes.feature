# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick proposal field strength to work so I can use Portfolio.

  @EALC27205 @EAIV27186
  Scenario: Pick proposal field strength capability executes
    Given the Portfolio eApp is open
    When capability EALC27205 (Pick proposal field strength) is invoked
    Then EAIV27186 (Competitor Field) is not empty
