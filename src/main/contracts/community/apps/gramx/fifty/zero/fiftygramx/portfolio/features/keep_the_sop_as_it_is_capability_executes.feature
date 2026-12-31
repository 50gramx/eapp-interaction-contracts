# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Keep the SOP as it is to work so I can use Portfolio.

  @EALC79014 @EAIV79035
  Scenario: Keep the SOP as it is capability executes
    Given the Portfolio eApp is open
    When capability EALC79014 (Keep the SOP as it is) is invoked
    Then EAIV79035 (SOP Decision) is not empty
