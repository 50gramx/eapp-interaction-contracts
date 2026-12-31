# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Board Filter, All to work so I can use Portfolio.

  @EALC76351 @EAIV76342
  Scenario: Board Filter, All capability executes
    Given the Portfolio eApp is open
    When capability EALC76351 (Board Filter, All) is invoked
    Then EAIV76342 (Board Filter) is not empty
