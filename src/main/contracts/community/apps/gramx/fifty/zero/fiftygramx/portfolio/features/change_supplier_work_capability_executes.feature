# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Change Supplier work to work so I can use Portfolio.

  @EALC76112 @EAIV27354 @EAIV76187
  Scenario: Change Supplier work capability executes
    Given the Portfolio eApp is open
    When capability EALC76112 (Change Supplier work) is invoked
    Then EAIV27354 (Suppliers and contracts Section Key) is not empty
    Then EAIV76187 (Supplier Section Title) is not empty
