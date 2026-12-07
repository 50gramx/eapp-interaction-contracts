# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sites
  # As a user, I want Pause Site to work so I can use Sites.

  @EALC65017 @EAIV65014 @EAIV65013
  Scenario: Pause Site capability executes
    Given EAIV65014 (Selected Site) is set to "test-value"
    When capability EALC65017 (Pause Site) is invoked
    Then EAIV65013 (Site) is not empty
