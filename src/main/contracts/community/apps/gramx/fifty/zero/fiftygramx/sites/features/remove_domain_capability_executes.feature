# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sites
  # As a user, I want Remove Domain to work so I can use Sites.

  @EALC65015 @EAIV65014 @EAIV65013
  Scenario: Remove Domain capability executes
    Given EAIV65014 (Selected Site) is set to "test-value"
    When capability EALC65015 (Remove Domain) is invoked
    Then EAIV65013 (Site) is not empty
