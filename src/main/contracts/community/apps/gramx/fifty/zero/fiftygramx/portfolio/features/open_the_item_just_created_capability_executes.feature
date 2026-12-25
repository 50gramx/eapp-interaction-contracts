# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open the item just created to work so I can use Portfolio.

  @EALC73220 @EAIV73263
  Scenario: Open the item just created capability executes
    Given the Portfolio eApp is open
    When capability EALC73220 (Open the item just created) is invoked
    Then EAIV73263 (Item Tab) is not empty
