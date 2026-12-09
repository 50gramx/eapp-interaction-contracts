# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Product to work so I can use Portfolio.

  @EALC27431 @EAIV27393
  Scenario: Pick Product capability executes
    Given the Portfolio eApp is open
    When capability EALC27431 (Pick Product) is invoked
    Then EAIV27393 (Definition of Done Id) is not empty
