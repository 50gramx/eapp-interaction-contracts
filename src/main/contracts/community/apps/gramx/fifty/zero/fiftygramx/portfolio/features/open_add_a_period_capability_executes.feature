# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open Add a period to work so I can use Portfolio.

  @EALC76111 @EAIV27338
  Scenario: Open Add a period capability executes
    Given the Portfolio eApp is open
    When capability EALC76111 (Open Add a period) is invoked
    Then EAIV27338 (Business figures New Product) is not empty
