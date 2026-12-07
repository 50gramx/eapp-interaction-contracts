# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sites
  # As a user, I want Open Site to work so I can use Sites.

  @EALC65011 @EAIV65014
  Scenario: Open Site capability executes
    Given the Sites eApp is open
    When capability EALC65011 (Open Site) is invoked
    Then EAIV65014 (Selected Site) is not empty
