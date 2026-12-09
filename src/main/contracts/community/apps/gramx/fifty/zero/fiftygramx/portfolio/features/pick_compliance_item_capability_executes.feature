# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick compliance item to work so I can use Portfolio.

  @EALC27261 @EAIV27230
  Scenario: Pick compliance item capability executes
    Given the Portfolio eApp is open
    When capability EALC27261 (Pick compliance item) is invoked
    Then EAIV27230 (Solution Compliance Id) is not empty
