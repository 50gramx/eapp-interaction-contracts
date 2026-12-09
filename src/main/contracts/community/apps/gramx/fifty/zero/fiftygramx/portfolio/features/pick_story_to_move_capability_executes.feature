# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Story To Move to work so I can use Portfolio.

  @EALC31100 @EAIV31102 @EAIV31103
  Scenario: Pick Story To Move capability executes
    Given the Portfolio eApp is open
    When capability EALC31100 (Pick Story To Move) is invoked
    Then EAIV31102 (Story To Move) is not empty
    Then EAIV31103 (Moving) is not empty
