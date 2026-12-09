# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Roadmap label Customer accepted to work so I can use Portfolio.

  @EALC27352 @EAIV27304
  Scenario: Pick Roadmap label Customer accepted capability executes
    Given the Portfolio eApp is open
    When capability EALC27352 (Pick Roadmap label Customer accepted) is invoked
    Then EAIV27304 (Roadmap Label) is not empty
