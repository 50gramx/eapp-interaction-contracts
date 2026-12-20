# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Gramx
  # As a user, I want Licence Summary to work so I can use Gramx.

  @EALC15054 @EAIV15026.EAMVT15006 @EAIV15027
  Scenario: Licence Summary capability executes
    Given EAIV15026.EAMVT15006 (EAIV15026.EAMVT15006) is set to "test-value"
    When capability EALC15054 (Licence Summary) is invoked
    Then EAIV15027 (Open Gramx) is not empty
