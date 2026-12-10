# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Gramx
  # As a user, I want Open Licences to work so I can use Gramx.

  @EALC15055 @EAIV15027
  Scenario: Open Licences capability executes
    Given the Gramx eApp is open
    When capability EALC15055 (Open Licences) is invoked
    Then EAIV15027 (Open Gramx) is not empty
