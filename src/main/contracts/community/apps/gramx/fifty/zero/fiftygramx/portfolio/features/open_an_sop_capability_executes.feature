# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open an SOP to work so I can use Portfolio.

  @EALC79006 @EAIV79013
  Scenario: Open an SOP capability executes
    Given the Portfolio eApp is open
    When capability EALC79006 (Open an SOP) is invoked
    Then EAIV79013 (Open SOP Id) is not empty
