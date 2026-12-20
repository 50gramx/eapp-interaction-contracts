# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Portfolio metrics section Outcomes: the key results this increment moved to work so I can use Portfolio.

  @EALC27501 @EAIV27468
  Scenario: Pick Portfolio metrics section Outcomes: the key results this increment moved capability executes
    Given the Portfolio eApp is open
    When capability EALC27501 (Pick Portfolio metrics section Outcomes: the key results this increment moved) is invoked
    Then EAIV27468 (Portfolio metrics Section Key) is not empty
