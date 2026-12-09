# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick proposal field kind to work so I can use Portfolio.

  @EALC27203 @EAIV27186
  Scenario: Pick proposal field kind capability executes
    Given the Portfolio eApp is open
    When capability EALC27203 (Pick proposal field kind) is invoked
    Then EAIV27186 (Competitor Field) is not empty
