# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Roadmap label Customer validated to work so I can use Portfolio.

  @EALC27351 @EAIV27304
  Scenario: Pick Roadmap label Customer validated capability executes
    Given the Portfolio eApp is open
    When capability EALC27351 (Pick Roadmap label Customer validated) is invoked
    Then EAIV27304 (Roadmap Label) is not empty
