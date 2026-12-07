# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sites
  # As a user, I want Load Sites to work so I can use Sites.

  @EALC65010 @EAIV65021 @EAIV65020 @EAIV65011
  Scenario: Load Sites capability executes
    Given the Sites eApp is open
    When capability EALC65010 (Load Sites) is invoked
    Then EAIV65021 (Sites Loading) is not empty
    Then EAIV65020 (Sites Error) is not empty
    Then EAIV65011 (Sites) is not empty
