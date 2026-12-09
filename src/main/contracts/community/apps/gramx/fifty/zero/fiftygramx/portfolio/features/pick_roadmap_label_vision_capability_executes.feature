# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Roadmap label Vision to work so I can use Portfolio.

  @EALC27346 @EAIV27304
  Scenario: Pick Roadmap label Vision capability executes
    Given the Portfolio eApp is open
    When capability EALC27346 (Pick Roadmap label Vision) is invoked
    Then EAIV27304 (Roadmap Label) is not empty
