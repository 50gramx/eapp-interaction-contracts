# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Gramx
  # As a user, I want Accept Terms Personal to work so I can use Gramx.

  @EALC15052 @EAIV15026.EAMVT15006 @EAIV15034 @EAIV15035 @EAIV15027
  Scenario: Accept Terms Personal capability executes
    Given EAIV15026.EAMVT15006 (EAIV15026.EAMVT15006) is set to "test-value"
    And EAIV15034 (Owned Field One) is set to "test-value"
    And EAIV15035 (Owned Field Two) is set to "test-value"
    When capability EALC15052 (Accept Terms Personal) is invoked
    Then EAIV15027 (Open Gramx) is not empty
