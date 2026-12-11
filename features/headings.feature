Feature: one heading per handbook topic
  A topic's heading says which module and section the text came from. A
  chapter that opens with its own title is shown under that title alone,
  and a chapter with no title is given its module id as one. A section is
  shown under one heading that carries its topic id and its title.

  Tracked by isaac-ijx8.

  Background:
    Given default Grover setup
    And the isaac file "/tmp/modules/marigold.galley/resources/isaac-manifest.edn" exists with:
      """
      {:id          :marigold.galley
       :version     "0.1.0"
       :description "The galley: what feeds the crew."
       :handbook    "marigold/galley/handbook.md"}
      """
    And the isaac file "/tmp/modules/marigold.galley/resources/marigold/galley/handbook.md" exists with:
      """
      # marigold.galley — the ship's galley

      The galley feeds the crew on every watch.

      ## Lighting the stove
      Check the flue before striking a match.
      """
    And the isaac file "/tmp/modules/marigold.charts/resources/isaac-manifest.edn" exists with:
      """
      {:id          :marigold.charts
       :version     "0.1.0"
       :description "The chart room."
       :handbook    "marigold/charts/handbook.md"}
      """
    And the isaac file "/tmp/modules/marigold.charts/resources/marigold/charts/handbook.md" exists with:
      """
      ## Plotting a course
      Set the destination beacon before requesting a plot.
      """
    And config file "isaac.edn" containing:
      """
      {:modules {:marigold.galley {:local/root "/tmp/modules/marigold.galley"}
                 :marigold.charts {:local/root "/tmp/modules/marigold.charts"}}}
      """

  @wip
  Scenario: a chapter that opens with its own title is shown under that title alone
    When isaac is run with "handbook marigold.galley"
    Then the stdout matches:
      | pattern                                                                           |
      | (?s)\A# marigold\.galley — the ship's galley\n\nThe galley feeds the crew on every |
    And the exit code is 0

  Scenario: a chapter with no title is given its module id as one
    When isaac is run with "handbook marigold.charts"
    Then the stdout matches:
      | pattern                                              |
      | (?s)\A# marigold\.charts\n\n## Plotting a course\nSet |
    And the exit code is 0

  @wip
  Scenario: a section is shown under one heading that carries its topic id and title
    When isaac is run with "handbook marigold.galley#lighting-the-stove"
    Then the stdout matches:
      | pattern                                                                            |
      | (?s)\A## marigold\.galley#lighting-the-stove — Lighting the stove\n\nCheck the flue |
    And the exit code is 0
