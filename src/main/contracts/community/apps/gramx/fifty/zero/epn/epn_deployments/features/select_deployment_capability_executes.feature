# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Operators
  # As a user, I want Select Deployment to work so I can use Operators.

  @EALC9009 @EAIV9004
  Scenario: Select Deployment capability executes
    Given the Operators eApp is open
    When capability EALC9009 (Select Deployment) is invoked
    Then EAIV9004 (Target Deployment ID Controller) is not empty
