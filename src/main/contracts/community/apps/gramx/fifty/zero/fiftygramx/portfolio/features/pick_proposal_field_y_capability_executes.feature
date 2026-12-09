# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick proposal field y to work so I can use Portfolio.

  @EALC27209 @EAIV27186
  Scenario: Pick proposal field y capability executes
    Given the Portfolio eApp is open
    When capability EALC27209 (Pick proposal field y) is invoked
    Then EAIV27186 (Competitor Field) is not empty
