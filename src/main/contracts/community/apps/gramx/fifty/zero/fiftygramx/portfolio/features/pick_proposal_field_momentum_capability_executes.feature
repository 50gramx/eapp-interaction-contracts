# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick proposal field momentum to work so I can use Portfolio.

  @EALC27207 @EAIV27186
  Scenario: Pick proposal field momentum capability executes
    Given the Portfolio eApp is open
    When capability EALC27207 (Pick proposal field momentum) is invoked
    Then EAIV27186 (Competitor Field) is not empty
