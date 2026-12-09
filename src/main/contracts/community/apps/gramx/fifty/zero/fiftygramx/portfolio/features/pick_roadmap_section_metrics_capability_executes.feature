# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Roadmap section Metrics to work so I can use Portfolio.

  @EALC27345 @EAIV27301
  Scenario: Pick Roadmap section Metrics capability executes
    Given the Portfolio eApp is open
    When capability EALC27345 (Pick Roadmap section Metrics) is invoked
    Then EAIV27301 (Roadmap Section Key) is not empty
