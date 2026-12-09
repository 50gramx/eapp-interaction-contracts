# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Roadmap section Summary to work so I can use Portfolio.

  @EALC27339 @EAIV27301
  Scenario: Pick Roadmap section Summary capability executes
    Given the Portfolio eApp is open
    When capability EALC27339 (Pick Roadmap section Summary) is invoked
    Then EAIV27301 (Roadmap Section Key) is not empty
