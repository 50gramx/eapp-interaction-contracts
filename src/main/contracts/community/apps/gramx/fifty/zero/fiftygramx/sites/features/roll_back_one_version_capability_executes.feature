# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sites
  # As a user, I want Roll Back One Version to work so I can use Sites.

  @EALC65016 @EAIV65014 @EAIV65013
  Scenario: Roll Back One Version capability executes
    Given EAIV65014 (Selected Site) is set to "test-value"
    When capability EALC65016 (Roll Back One Version) is invoked
    Then EAIV65013 (Site) is not empty
