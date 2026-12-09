# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick context label Customer accepted to work so I can use Portfolio.

  @EALC27246 @EAIV27211
  Scenario: Pick context label Customer accepted capability executes
    Given the Portfolio eApp is open
    When capability EALC27246 (Pick context label Customer accepted) is invoked
    Then EAIV27211 (Solution Context Label) is not empty
