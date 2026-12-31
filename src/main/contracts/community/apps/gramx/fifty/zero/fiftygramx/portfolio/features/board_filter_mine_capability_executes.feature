# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Board Filter, Mine to work so I can use Portfolio.

  @EALC76352 @EAIV76342
  Scenario: Board Filter, Mine capability executes
    Given the Portfolio eApp is open
    When capability EALC76352 (Board Filter, Mine) is invoked
    Then EAIV76342 (Board Filter) is not empty
