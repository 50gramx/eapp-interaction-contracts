# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Roadmap label Simulated to work so I can use Portfolio.

  @EALC27348 @EAIV27304
  Scenario: Pick Roadmap label Simulated capability executes
    Given the Portfolio eApp is open
    When capability EALC27348 (Pick Roadmap label Simulated) is invoked
    Then EAIV27304 (Roadmap Label) is not empty
