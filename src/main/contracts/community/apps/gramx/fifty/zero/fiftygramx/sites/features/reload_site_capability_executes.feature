# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sites
  # As a user, I want Reload Site to work so I can use Sites.

  @EALC65012 @EAIV65014 @EAIV65013
  Scenario: Reload Site capability executes
    Given EAIV65014 (Selected Site) is set to "test-value"
    When capability EALC65012 (Reload Site) is invoked
    Then EAIV65013 (Site) is not empty
