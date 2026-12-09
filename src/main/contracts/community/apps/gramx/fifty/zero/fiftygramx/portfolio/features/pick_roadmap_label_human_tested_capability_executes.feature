# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Roadmap label Human tested to work so I can use Portfolio.

  @EALC27350 @EAIV27304
  Scenario: Pick Roadmap label Human tested capability executes
    Given the Portfolio eApp is open
    When capability EALC27350 (Pick Roadmap label Human tested) is invoked
    Then EAIV27304 (Roadmap Label) is not empty
