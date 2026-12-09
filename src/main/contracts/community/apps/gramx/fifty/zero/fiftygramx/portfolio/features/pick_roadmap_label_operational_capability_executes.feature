# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Roadmap label Operational to work so I can use Portfolio.

  @EALC27353 @EAIV27304
  Scenario: Pick Roadmap label Operational capability executes
    Given the Portfolio eApp is open
    When capability EALC27353 (Pick Roadmap label Operational) is invoked
    Then EAIV27304 (Roadmap Label) is not empty
