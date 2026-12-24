# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Story To Edit to work so I can use Portfolio.

  @EALC31303 @EAIV31310 @EAIV31311 @EAIV31312 @EAIV31314
  Scenario: Pick Story To Edit capability executes
    Given the Portfolio eApp is open
    When capability EALC31303 (Pick Story To Edit) is invoked
    Then EAIV31310 (Edit Story Number) is not empty
    Then EAIV31311 (Edit Story Title) is not empty
    Then EAIV31312 (Edit Story Estimate) is not empty
    Then EAIV31314 (Edit Result) is not empty
