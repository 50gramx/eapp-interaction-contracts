# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Evo
  # As a user, I want Take Hand-off to work so I can use Evo.

  @EALC6039 @EAIV6062
  Scenario: Take Hand-off capability executes
    Given the Evo eApp is open
    When capability EALC6039 (Take Hand-off) is invoked
    Then EAIV6062 (Hand-off) is not empty
