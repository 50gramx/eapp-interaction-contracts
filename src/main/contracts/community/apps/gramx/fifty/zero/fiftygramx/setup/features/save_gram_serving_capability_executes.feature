# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Setup
  # As a user, I want Save Gram Serving to work so I can use Setup.

  @EALC67105 @EAIV67103 @EAIV67106 @EAIV67102
  Scenario: Save Gram Serving capability executes
    Given EAIV67103 (Chosen Gram) is set to "test-value"
    And EAIV67106 (Serving Value) is set to "test-value"
    When capability EALC67105 (Save Gram Serving) is invoked
    Then EAIV67102 (Gram Serving Answer) is not empty
