# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Business figures section Revenue to work so I can use Portfolio.

  @EALC27376 @EAIV27332
  Scenario: Pick Business figures section Revenue capability executes
    Given the Portfolio eApp is open
    When capability EALC27376 (Pick Business figures section Revenue) is invoked
    Then EAIV27332 (Business figures Section Key) is not empty
