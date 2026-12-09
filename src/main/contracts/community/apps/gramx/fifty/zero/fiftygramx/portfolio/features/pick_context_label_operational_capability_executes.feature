# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick context label Operational to work so I can use Portfolio.

  @EALC27247 @EAIV27211
  Scenario: Pick context label Operational capability executes
    Given the Portfolio eApp is open
    When capability EALC27247 (Pick context label Operational) is invoked
    Then EAIV27211 (Solution Context Label) is not empty
