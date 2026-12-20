# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Portfolio metrics section Competency (self-assessment) to work so I can use Portfolio.

  @EALC27502 @EAIV27468
  Scenario: Pick Portfolio metrics section Competency (self-assessment) capability executes
    Given the Portfolio eApp is open
    When capability EALC27502 (Pick Portfolio metrics section Competency (self-assessment)) is invoked
    Then EAIV27468 (Portfolio metrics Section Key) is not empty
