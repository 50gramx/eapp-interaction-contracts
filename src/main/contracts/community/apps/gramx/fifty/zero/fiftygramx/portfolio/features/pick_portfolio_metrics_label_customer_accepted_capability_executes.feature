# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Portfolio metrics label Customer accepted to work so I can use Portfolio.

  @EALC27509 @EAIV27471
  Scenario: Pick Portfolio metrics label Customer accepted capability executes
    Given the Portfolio eApp is open
    When capability EALC27509 (Pick Portfolio metrics label Customer accepted) is invoked
    Then EAIV27471 (Portfolio metrics Label) is not empty
