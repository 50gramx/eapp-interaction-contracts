# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Change Metrics competency to work so I can use Portfolio.

  @EALC76116 @EAIV27468 @EAIV76200
  Scenario: Change Metrics competency capability executes
    Given the Portfolio eApp is open
    When capability EALC76116 (Change Metrics competency) is invoked
    Then EAIV27468 (Portfolio metrics Section Key) is not empty
    Then EAIV76200 (Metrics Section Title) is not empty
