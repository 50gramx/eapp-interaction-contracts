# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Roadmap section Release details to work so I can use Portfolio.

  @EALC27342 @EAIV27301
  Scenario: Pick Roadmap section Release details capability executes
    Given the Portfolio eApp is open
    When capability EALC27342 (Pick Roadmap section Release details) is invoked
    Then EAIV27301 (Roadmap Section Key) is not empty
