# Generated from fixtures/applicability-fixtures.json by scripts/gherkin.mjs; edit the JSON, not this file.
Feature: evaluate
  Fact records and the applicability entry ids that apply to each, under the International rules: at night unless the record states `fact:time: time:day`, which adds the day shapes. An `expect` element is a bare entry id, or `{entry, modality}` asserting the modality that entry carries once `modality_by` and `modality_shifts` are applied. An implementation in any language should reproduce these exactly, using README.md's predicate semantics.

  Scenario: sailing yacht 11.6 m under sail
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:length_m": 11.6
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:25a |          |
      | rule:25b |          |
      | rule:25c |          |

  Scenario: same yacht motoring
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:length_m": 11.6
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry           | modality |
      | rule:23a_i      |          |
      | rule:23a_ii     |          |
      | rule:23a_iii_iv |          |
      | rule:23d_i      |          |

  Scenario: power vessel 15 m underway
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:length_m": 15
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry           | modality |
      | rule:23a_i      |          |
      | rule:23a_ii     |          |
      | rule:23a_iii_iv |          |

  Scenario: power vessel 55 m underway
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:length_m": 55
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry           | modality |
      | rule:23a_i      |          |
      | rule:23a_ii     |          |
      | rule:23a_iii_iv |          |

  Scenario: 6 m outboard, max speed 6 kn
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:length_m": 6,
            "fact:max_speed_kn": 6
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry           | modality |
      | rule:23a_i      |          |
      | rule:23a_ii     |          |
      | rule:23a_iii_iv |          |
      | rule:23d_i      |          |
      | rule:23d_ii     |          |

  Scenario: 6 m outboard, max speed 20 kn
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:length_m": 6,
            "fact:max_speed_kn": 20
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry           | modality |
      | rule:23a_i      |          |
      | rule:23a_ii     |          |
      | rule:23a_iii_iv |          |
      | rule:23d_i      |          |

  Scenario: dinghy under sail, 3.5 m
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:length_m": 3.5
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry      | modality |
      | rule:25a   |          |
      | rule:25b   |          |
      | rule:25c   |          |
      | rule:25d_i |          |

  Scenario: 10 m vessel under oars
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:oars",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:length_m": 10
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry       | modality |
      | rule:25d_ii |          |

  Scenario: 3 m vessel under oars, fishing
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:oars",
            "fact:activity": "activity:fishing",
            "fact:position": "position:underway",
            "fact:length_m": 3,
            "fact:making_way": true
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry        | modality |
      | rule:26c_i   |          |
      | rule:26c_iii |          |

  Scenario: motoring but drifting in neutral, 11.6 m
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": false,
            "fact:length_m": 11.6
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry           | modality |
      | rule:23a_i      |          |
      | rule:23a_ii     |          |
      | rule:23a_iii_iv |          |
      | rule:23d_i      |          |

  Scenario: anchored, 11.6 m
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:none",
            "fact:position": "position:anchored",
            "fact:length_m": 11.6
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:30a |          |
      | rule:30b |          |
      | rule:30c |          |

  Scenario: anchored, 6 m, clear of the channel
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:anchored",
            "fact:length_m": 6,
            "fact:near_channel": false
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:30a |          |
      | rule:30b |          |
      | rule:30c |          |
      | rule:30e |          |

  Scenario: aground, 15 m
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:aground",
            "fact:length_m": 15
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry      | modality |
      | rule:30d   |          |
      | rule:30d_i |          |

  Scenario: aground, 10 m (30(f) relief from the red lights only, not the anchor lights)
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:aground",
            "fact:length_m": 10
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:30d |          |

  Scenario: fishing, aground, 30 m
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:fishing",
            "fact:position": "position:aground",
            "fact:length_m": 30
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry      | modality |
      | rule:30d   |          |
      | rule:30d_i |          |

  Scenario: trawler, aground, 30 m
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:trawling",
            "fact:position": "position:aground",
            "fact:length_m": 30
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry      | modality |
      | rule:30d   |          |
      | rule:30d_i |          |

  Scenario: fishing at anchor, 30 m
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:fishing",
            "fact:position": "position:anchored",
            "fact:length_m": 30
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry      | modality |
      | rule:26c_i |          |
      | rule:30a   |          |
      | rule:30b   |          |
      | rule:30c   |          |

  Scenario: trawler 30 m making way
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:trawling",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 30
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry        | modality |
      | rule:26b_i   |          |
      | rule:26b_ii  |          |
      | rule:26b_iii |          |

  Scenario: trawler 30 m drifting
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:trawling",
            "fact:position": "position:underway",
            "fact:making_way": false,
            "fact:length_m": 30
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry       | modality |
      | rule:26b_i  |          |
      | rule:26b_ii |          |

  Scenario: fishing other than trawling, gear out 200 m, not making way
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:fishing",
            "fact:position": "position:underway",
            "fact:making_way": false,
            "fact:length_m": 12,
            "fact:gear_extent_m": 200
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry       | modality |
      | rule:26c_i  |          |
      | rule:26c_ii |          |

  Scenario: not under command, making way
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:nuc",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 40
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry        | modality |
      | rule:27a_i   |          |
      | rule:27a_iii |          |

  Scenario: not under command, drifting
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:nuc",
            "fact:position": "position:underway",
            "fact:making_way": false,
            "fact:length_m": 40
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry      | modality |
      | rule:27a_i |          |

  Scenario: restricted in ability to maneuver, at anchor
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:ram",
            "fact:position": "position:anchored",
            "fact:length_m": 60
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry       | modality |
      | rule:27b_i  |          |
      | rule:27b_iv |          |
      | rule:30a    |          |
      | rule:30c    |          |

  Scenario: dredger, restricted, obstruction to port, making way
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:ram_underwater",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 45,
            "fact:obstruction_exists": true,
            "fact:obstruction_side": "obstruction_side:port"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry        | modality |
      | rule:27b_i   |          |
      | rule:27b_iii |          |
      | rule:27d     |          |

  Scenario: towing astern, tow 150 m
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:towing",
            "fact:position": "position:underway",
            "fact:length_m": 40,
            "fact:tow_length_m": 150
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry          | modality |
      | rule:24a_i     |          |
      | rule:24a_ii_iv |          |
      | rule:24d       |          |

  Scenario: towing astern, tow 300 m
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:towing",
            "fact:position": "position:underway",
            "fact:length_m": 40,
            "fact:tow_length_m": 300
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry                   | modality |
      | rule:24a_i:exceeds_200m |          |
      | rule:24a_ii_iv          |          |
      | rule:24d                |          |

  Scenario: towing astern, at anchor (issue #44: Rule 23 running lights not imported)
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:towing",
            "fact:position": "position:anchored",
            "fact:length_m": 40,
            "fact:tow_length_m": 150
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry          | modality |
      | rule:24a_i     |          |
      | rule:24a_ii_iv |          |
      | rule:30a       |          |
      | rule:30b       |          |
      | rule:30c       |          |
      | rule:24d       |          |

  Scenario: pushing ahead, composite unit
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:pushing",
            "fact:position": "position:underway",
            "fact:length_m": 30,
            "fact:composite_unit": true
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:24b |          |

  Scenario: pushing ahead, composite unit, at anchor (issue #44: Rule 23 running lights not imported)
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:pushing",
            "fact:position": "position:anchored",
            "fact:length_m": 30,
            "fact:composite_unit": true
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:24b |          |
      | rule:30a |          |
      | rule:30b |          |
      | rule:30c |          |

  Scenario: pushing ahead, not a composite unit
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:pushing",
            "fact:position": "position:underway",
            "fact:length_m": 30,
            "fact:composite_unit": false
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:24c |          |
      | rule:24d |          |

  Scenario: a sailing vessel pushing ahead: 24(c) opens on a power-driven vessel
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:pushing",
            "fact:position": "position:underway",
            "fact:length_m": 30,
            "fact:composite_unit": false
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:25a |          |
      | rule:25c |          |

  Scenario: a vessel under oars pushing ahead: 24(c) opens on a power-driven vessel
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:oars",
            "fact:activity": "activity:pushing",
            "fact:position": "position:underway",
            "fact:length_m": 8,
            "fact:composite_unit": false
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry       | modality |
      | rule:25d_ii |          |

  Scenario: 25(a)-(d)(i): 6.9 m sailing vessel pushing ahead
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:pushing",
            "fact:position": "position:underway",
            "fact:length_m": 6.9,
            "fact:composite_unit": false
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry      | modality |
      | rule:25a   |          |
      | rule:25b   |          |
      | rule:25c   |          |
      | rule:25d_i |          |

  Scenario: 25(a)-(d)(i): 7.0 m sailing vessel pushing ahead
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:pushing",
            "fact:position": "position:underway",
            "fact:length_m": 7,
            "fact:composite_unit": false
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:25a |          |
      | rule:25b |          |
      | rule:25c |          |

  Scenario: 25(a)-(d)(i): 19.9 m sailing vessel pushing ahead
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:pushing",
            "fact:position": "position:underway",
            "fact:length_m": 19.9,
            "fact:composite_unit": false
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:25a |          |
      | rule:25b |          |
      | rule:25c |          |

  Scenario: 25(a)-(d)(i): 20.0 m sailing vessel pushing ahead
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:pushing",
            "fact:position": "position:underway",
            "fact:length_m": 20,
            "fact:composite_unit": false
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:25a |          |
      | rule:25c |          |

  Scenario: 25(a)-(d)(i): 6.9 m sailing vessel towing astern
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:towing",
            "fact:position": "position:underway",
            "fact:length_m": 6.9,
            "fact:tow_length_m": 50
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry      | modality |
      | rule:25a   |          |
      | rule:25b   |          |
      | rule:25c   |          |
      | rule:25d_i |          |

  Scenario: 25(a)-(d)(i): 7.0 m sailing vessel towing astern
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:towing",
            "fact:position": "position:underway",
            "fact:length_m": 7,
            "fact:tow_length_m": 50
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:25a |          |
      | rule:25b |          |
      | rule:25c |          |

  Scenario: 25(a)-(d)(i): 19.9 m sailing vessel towing astern
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:towing",
            "fact:position": "position:underway",
            "fact:length_m": 19.9,
            "fact:tow_length_m": 50
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:25a |          |
      | rule:25b |          |
      | rule:25c |          |

  Scenario: 25(a)-(d)(i): 20.0 m sailing vessel towing astern
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:towing",
            "fact:position": "position:underway",
            "fact:length_m": 20,
            "fact:tow_length_m": 50
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:25a |          |
      | rule:25c |          |

  Scenario: 25(d)(ii): 6.9 m vessel under oars pushing ahead, no length gate
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:oars",
            "fact:activity": "activity:pushing",
            "fact:position": "position:underway",
            "fact:length_m": 6.9,
            "fact:composite_unit": false
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry       | modality |
      | rule:25d_ii |          |

  Scenario: 25(d)(ii): 7.0 m vessel under oars pushing ahead, no length gate
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:oars",
            "fact:activity": "activity:pushing",
            "fact:position": "position:underway",
            "fact:length_m": 7,
            "fact:composite_unit": false
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry       | modality |
      | rule:25d_ii |          |

  Scenario: 25(d)(ii): 19.9 m vessel under oars pushing ahead, no length gate
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:oars",
            "fact:activity": "activity:pushing",
            "fact:position": "position:underway",
            "fact:length_m": 19.9,
            "fact:composite_unit": false
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry       | modality |
      | rule:25d_ii |          |

  Scenario: 25(d)(ii): 20.0 m vessel under oars pushing ahead, no length gate
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:oars",
            "fact:activity": "activity:pushing",
            "fact:position": "position:underway",
            "fact:length_m": 20,
            "fact:composite_unit": false
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry       | modality |
      | rule:25d_ii |          |

  Scenario: 25(d)(ii): 6.9 m vessel under oars towing astern, no length gate
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:oars",
            "fact:activity": "activity:towing",
            "fact:position": "position:underway",
            "fact:length_m": 6.9,
            "fact:tow_length_m": 50
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry       | modality |
      | rule:25d_ii |          |

  Scenario: 25(d)(ii): 7.0 m vessel under oars towing astern, no length gate
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:oars",
            "fact:activity": "activity:towing",
            "fact:position": "position:underway",
            "fact:length_m": 7,
            "fact:tow_length_m": 50
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry       | modality |
      | rule:25d_ii |          |

  Scenario: 25(d)(ii): 19.9 m vessel under oars towing astern, no length gate
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:oars",
            "fact:activity": "activity:towing",
            "fact:position": "position:underway",
            "fact:length_m": 19.9,
            "fact:tow_length_m": 50
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry       | modality |
      | rule:25d_ii |          |

  Scenario: 25(d)(ii): 20.0 m vessel under oars towing astern, no length gate
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:oars",
            "fact:activity": "activity:towing",
            "fact:position": "position:underway",
            "fact:length_m": 20,
            "fact:tow_length_m": 50
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry       | modality |
      | rule:25d_ii |          |

  Scenario: 24(b): a sailing vessel pushing in a composite unit is regarded as power-driven, not Rule 25
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:pushing",
            "fact:position": "position:underway",
            "fact:length_m": 30,
            "fact:composite_unit": true
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:24b |          |

  Scenario: 24(b): a vessel under oars pushing in a composite unit is regarded as power-driven, not Rule 25
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:oars",
            "fact:activity": "activity:pushing",
            "fact:position": "position:underway",
            "fact:length_m": 30,
            "fact:composite_unit": true
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:24b |          |

  Scenario: 24(a)(v): a sailing vessel towing 200.1 m by day shows no diamond, 24(a) opens on a power-driven vessel
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:towing",
            "fact:position": "position:underway",
            "fact:length_m": 30,
            "fact:tow_length_m": 200.1,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:25a |          |
      | rule:25c |          |

  Scenario: 24(a)(v): a vessel under oars towing 200.1 m by day shows no diamond, 24(a) opens on a power-driven vessel
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:oars",
            "fact:activity": "activity:towing",
            "fact:position": "position:underway",
            "fact:length_m": 30,
            "fact:tow_length_m": 200.1,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry       | modality |
      | rule:25d_ii |          |

  Scenario: 25(a): a sailing vessel pushing ahead, at anchor, shows Rule 30 alone
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:pushing",
            "fact:position": "position:anchored",
            "fact:length_m": 30,
            "fact:composite_unit": false
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:30a |          |
      | rule:30b |          |
      | rule:30c |          |

  Scenario: 25(a): a sailing vessel towing astern, at anchor, shows Rule 30 alone
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:towing",
            "fact:position": "position:anchored",
            "fact:length_m": 30,
            "fact:tow_length_m": 50
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:30a |          |
      | rule:30b |          |
      | rule:30c |          |

  Scenario: Rule 25: a sailing vessel pushing ahead, US Inland
    Given the circumstances under "us/inland":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:pushing",
            "fact:position": "position:underway",
            "fact:length_m": 30,
            "fact:composite_unit": false
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:25a |          |
      | rule:25c |          |

  Scenario: Rule 25: a sailing vessel towing astern, US Inland
    Given the circumstances under "us/inland":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:towing",
            "fact:position": "position:underway",
            "fact:length_m": 30,
            "fact:tow_length_m": 50
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:25a |          |
      | rule:25c |          |

  Scenario: Rule 25: a vessel under oars pushing ahead, US Inland
    Given the circumstances under "us/inland":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:oars",
            "fact:activity": "activity:pushing",
            "fact:position": "position:underway",
            "fact:length_m": 30,
            "fact:composite_unit": false
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry                             | modality |
      | rule:25d_ii                       |          |
      | rule:25d_ii:all_round_white_light |          |

  Scenario: Rule 25: a vessel under oars towing astern, US Inland
    Given the circumstances under "us/inland":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:oars",
            "fact:activity": "activity:towing",
            "fact:position": "position:underway",
            "fact:length_m": 30,
            "fact:tow_length_m": 50
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry                             | modality |
      | rule:25d_ii                       |          |
      | rule:25d_ii:all_round_white_light |          |

  Scenario: pushing ahead, not a composite unit, at anchor (issue #44: Rule 23 running lights not imported)
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:pushing",
            "fact:position": "position:anchored",
            "fact:length_m": 30,
            "fact:composite_unit": false
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:24c |          |
      | rule:30a |          |
      | rule:30b |          |
      | rule:30c |          |
      | rule:24d |          |

  Scenario: constrained by draft
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:cbd",
            "fact:position": "position:underway",
            "fact:length_m": 200
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry   | modality |
      | rule:28 |          |

  Scenario: constrained by draft, at anchor (issue #14: Rule 28 is an underway-only signal, so Rule 30 alone)
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:cbd",
            "fact:position": "position:anchored",
            "fact:length_m": 200
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:30a |          |
      | rule:30c |          |

  Scenario: on pilotage duty, underway
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:pilot",
            "fact:position": "position:underway",
            "fact:length_m": 20
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:29a |          |

  Scenario: mine clearance, underway
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:mine",
            "fact:position": "position:underway",
            "fact:length_m": 60
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry                   | modality |
      | rule:27f                |          |
      | rule:27f:rule_23a_or_30 |          |

  Scenario: mine clearance, 10 m, underway: 27(g) lifts the greens, not Rule 23(a)
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:mine",
            "fact:position": "position:underway",
            "fact:length_m": 10
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry                   | modality |
      | rule:27f                |          |
      | rule:27f:rule_23a_or_30 |          |
      | rule:27g                |          |

  Scenario: mine clearance, at anchor (issue #14: Rule 30 lights imported, not Rule 23)
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:mine",
            "fact:position": "position:anchored",
            "fact:length_m": 60
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry                   | modality |
      | rule:27f                |          |
      | rule:27f:rule_23a_or_30 |          |
      | rule:30a                |          |
      | rule:30c                |          |

  Scenario: diving operations from a small vessel
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:diving",
            "fact:position": "position:underway",
            "fact:length_m": 9,
            "fact:full_display_impracticable": true
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry      | modality |
      | rule:27b_i |          |
      | rule:27e_i |          |

  Scenario: air-cushion vessel in non-displacement mode
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:length_m": 25,
            "fact:non_displacement": true
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry           | modality |
      | rule:23a_i      |          |
      | rule:23a_ii     |          |
      | rule:23a_iii_iv |          |
      | rule:23b        |          |

  Scenario: 23(d)(i) boundary: 11.9 m power vessel underway
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:length_m": 11.9
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry           | modality |
      | rule:23a_i      |          |
      | rule:23a_ii     |          |
      | rule:23a_iii_iv |          |
      | rule:23d_i      |          |

  Scenario: 23(d)(i) boundary: 12.0 m power vessel underway
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:length_m": 12
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry           | modality |
      | rule:23a_i      |          |
      | rule:23a_ii     |          |
      | rule:23a_iii_iv |          |

  Scenario: 23(d)(ii) length boundary: 6.9 m power vessel, max speed 7 kn
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:length_m": 6.9,
            "fact:max_speed_kn": 7
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry           | modality |
      | rule:23a_i      |          |
      | rule:23a_ii     |          |
      | rule:23a_iii_iv |          |
      | rule:23d_i      |          |
      | rule:23d_ii     |          |

  Scenario: 23(d)(ii) length boundary: 7.0 m power vessel, max speed 7 kn
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:length_m": 7,
            "fact:max_speed_kn": 7
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry           | modality |
      | rule:23a_i      |          |
      | rule:23a_ii     |          |
      | rule:23a_iii_iv |          |
      | rule:23d_i      |          |

  Scenario: 23(d)(ii) speed boundary: 6.9 m power vessel, max speed 7.0 kn
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:length_m": 6.9,
            "fact:max_speed_kn": 7
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry           | modality |
      | rule:23a_i      |          |
      | rule:23a_ii     |          |
      | rule:23a_iii_iv |          |
      | rule:23d_i      |          |
      | rule:23d_ii     |          |

  Scenario: 23(d)(ii) speed boundary: 6.9 m power vessel, max speed 7.1 kn
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:length_m": 6.9,
            "fact:max_speed_kn": 7.1
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry           | modality |
      | rule:23a_i      |          |
      | rule:23a_ii     |          |
      | rule:23a_iii_iv |          |
      | rule:23d_i      |          |

  Scenario: 25(b) boundary: 19.9 m sailing vessel underway
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:length_m": 19.9
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:25a |          |
      | rule:25b |          |
      | rule:25c |          |

  Scenario: 25(b) boundary: 20.0 m sailing vessel underway
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:length_m": 20
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:25a |          |
      | rule:25c |          |

  Scenario: 25(d)(i) boundary: 6.9 m sailing vessel underway
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:length_m": 6.9
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry      | modality |
      | rule:25a   |          |
      | rule:25b   |          |
      | rule:25c   |          |
      | rule:25d_i |          |

  Scenario: 25(d)(i) boundary: 7.0 m sailing vessel underway
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:length_m": 7
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:25a |          |
      | rule:25b |          |
      | rule:25c |          |

  Scenario: 30(b) boundary: anchored, 49.9 m
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:position": "position:anchored",
            "fact:length_m": 49.9
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:30a |          |
      | rule:30b |          |
      | rule:30c |          |

  Scenario: 30(b) boundary: anchored, 50.0 m
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:position": "position:anchored",
            "fact:length_m": 50
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:30a |          |
      | rule:30c |          |

  Scenario: 30d boundary: aground, 11.9 m
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:position": "position:aground",
            "fact:length_m": 11.9
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:30d |          |

  Scenario: 30d boundary: aground, 12.0 m
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:position": "position:aground",
            "fact:length_m": 12
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry      | modality |
      | rule:30d   |          |
      | rule:30d_i |          |

  Scenario: 30(e) boundary: anchored, clear of channel, 6.9 m
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:position": "position:anchored",
            "fact:near_channel": false,
            "fact:length_m": 6.9
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:30a |          |
      | rule:30b |          |
      | rule:30c |          |
      | rule:30e |          |

  Scenario: 30(e) boundary: anchored, clear of channel, 7.0 m
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:position": "position:anchored",
            "fact:near_channel": false,
            "fact:length_m": 7
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:30a |          |
      | rule:30b |          |
      | rule:30c |          |

  Scenario: 24a tow-length boundary: towing 200.0 m
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:towing",
            "fact:position": "position:underway",
            "fact:length_m": 20,
            "fact:tow_length_m": 200
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry          | modality |
      | rule:24a_i     |          |
      | rule:24a_ii_iv |          |
      | rule:24d       |          |

  Scenario: 24a tow-length boundary: towing 200.1 m
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:towing",
            "fact:position": "position:underway",
            "fact:length_m": 20,
            "fact:tow_length_m": 200.1
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry                   | modality |
      | rule:24a_i:exceeds_200m |          |
      | rule:24a_ii_iv          |          |
      | rule:24d                |          |

  Scenario: 26(c)(ii) boundary: fishing, gear extent 150.0 m
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:activity": "activity:fishing",
            "fact:position": "position:underway",
            "fact:gear_extent_m": 150
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry      | modality |
      | rule:26c_i |          |

  Scenario: 26(c)(ii) boundary: fishing, gear extent 150.1 m
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:activity": "activity:fishing",
            "fact:position": "position:underway",
            "fact:gear_extent_m": 150.1
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry       | modality |
      | rule:26c_ii |          |
      | rule:26c_i  |          |

  Scenario: wing-in-ground craft near the surface, 25 m
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:wig": true,
            "fact:wig_near_surface": true,
            "fact:length_m": 25
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry           | modality |
      | rule:23a_i      |          |
      | rule:23a_ii     |          |
      | rule:23a_iii_iv |          |
      | rule:23c        |          |
      | rule:31         |          |

  Scenario: wing-in-ground craft cruising, not near the surface, 25 m
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:wig": true,
            "fact:wig_near_surface": false,
            "fact:length_m": 25
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry           | modality |
      | rule:23a_i      |          |
      | rule:23a_ii     |          |
      | rule:23a_iii_iv |          |
      | rule:31         |          |

  Scenario: vessel or object being towed astern
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:activity": "activity:being_towed",
            "fact:position": "position:underway",
            "fact:length_m": 15
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:24e |          |

  Scenario: fishing other than trawling, making way
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:activity": "activity:fishing",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 12
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry        | modality |
      | rule:26c_i   |          |
      | rule:26c_iii |          |

  Scenario: yacht 11.6 m moored alongside a quay
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:moored",
            "fact:on_mooring_buoy": false,
            "fact:length_m": 11.6
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry | modality |

  Scenario: same yacht made fast to a mooring buoy, US Inland
    Given the circumstances under "us/inland":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:moored",
            "fact:on_mooring_buoy": true,
            "fact:length_m": 11.6
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry                 | modality |
      | rule:30a:mooring_buoy |          |
      | rule:30b:mooring_buoy |          |

  Scenario: Inland 30(b) length boundary: on a mooring buoy at 49.9 m, US Inland
    Given the circumstances under "us/inland":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:moored",
            "fact:on_mooring_buoy": true,
            "fact:length_m": 49.9
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry                 | modality |
      | rule:30a:mooring_buoy |          |
      | rule:30b:mooring_buoy |          |

  Scenario: Inland 30(b) length boundary: on a mooring buoy at 50.0 m, US Inland
    Given the circumstances under "us/inland":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:moored",
            "fact:on_mooring_buoy": true,
            "fact:length_m": 50
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry                 | modality |
      | rule:30a:mooring_buoy |          |

  Scenario: same yacht made fast to a mooring buoy, International
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:moored",
            "fact:on_mooring_buoy": true,
            "fact:length_m": 11.6
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry | modality |

  Scenario: constrained by draft, US Inland: Rule 28 is [Reserved], the record is out of vocabulary and selects nothing
    Given the circumstances under "us/inland":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:cbd",
            "fact:position": "position:underway",
            "fact:length_m": 200
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry | modality |

  Scenario: constrained by draft, US Inland, by day: the cylinder is suppressed with the lights
    Given the circumstances under "us/inland":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:cbd",
            "fact:position": "position:underway",
            "fact:length_m": 200,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry | modality |

  Scenario: 6 m outboard, max speed 6 kn, US Inland: 23(d)(ii) has no Inland counterpart, 23(d)(i) is replaced by 23(d), 23(a) is inherited
    Given the circumstances under "us/inland":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:length_m": 6,
            "fact:max_speed_kn": 6
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry           | modality |
      | rule:23a_i      |          |
      | rule:23a_ii     |          |
      | rule:23a_iii_iv |          |
      | rule:23d        |          |

  Scenario: constrained by draft, at anchor, US Inland: Rule 30 is inherited untouched
    Given the circumstances under "us/inland":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:cbd",
            "fact:position": "position:anchored",
            "fact:length_m": 200
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:30a |          |
      | rule:30c |          |

  Scenario: same yacht motoring, US Inland: 23(d)(i) is replaced by Inland 23(d)
    Given the circumstances under "us/inland":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:length_m": 11.6
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry           | modality |
      | rule:23a_i      |          |
      | rule:23a_ii     |          |
      | rule:23a_iii_iv |          |
      | rule:23d        |          |

  Scenario: pushing ahead, not a composite unit, US Inland: 24(c)(iii) replaces the sternlight with two towing lights
    Given the circumstances under "us/inland":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:pushing",
            "fact:position": "position:underway",
            "fact:length_m": 30,
            "fact:composite_unit": false
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry                    | modality |
      | rule:24c:towing_lights   |          |
      | rule:24c:underway_lights |          |
      | rule:24d                 |          |

  Scenario: pushing ahead, not a composite unit, at anchor, US Inland (issue #137 review: sidelights/towing lights are underway-gated, masthead only at anchor)
    Given the circumstances under "us/inland":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:pushing",
            "fact:position": "position:anchored",
            "fact:length_m": 30,
            "fact:composite_unit": false
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry                  | modality |
      | rule:24c:towing_lights |          |
      | rule:30a               |          |
      | rule:30b               |          |
      | rule:30c               |          |
      | rule:24d               |          |

  Scenario: motorsailing yacht 11.6 m at night: 25(e) leaves no trace
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:length_m": 11.6,
            "fact:motorsailing": true
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry           | modality |
      | rule:23a_i      |          |
      | rule:23a_ii     |          |
      | rule:23a_iii_iv |          |
      | rule:23d_i      |          |

  Scenario: motorsailing yacht 11.6 m by day
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:length_m": 11.6,
            "fact:motorsailing": true,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry           | modality |
      | rule:23a_i      |          |
      | rule:23a_ii     |          |
      | rule:23a_iii_iv |          |
      | rule:23d_i      |          |
      | rule:25e        |          |

  Scenario: sailing yacht 11.6 m under sail by day: no shape
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:length_m": 11.6,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:25a |          |
      | rule:25b |          |
      | rule:25c |          |

  Scenario: power vessel 15 m underway by day: no shape
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:length_m": 15,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry           | modality |
      | rule:23a_i      |          |
      | rule:23a_ii     |          |
      | rule:23a_iii_iv |          |

  Scenario: towing astern, tow 150 m, by day
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:towing",
            "fact:position": "position:underway",
            "fact:length_m": 40,
            "fact:tow_length_m": 150,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry          | modality |
      | rule:24a_i     |          |
      | rule:24a_ii_iv |          |
      | rule:24d       |          |

  Scenario: towing astern, tow 300 m, by day
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:towing",
            "fact:position": "position:underway",
            "fact:length_m": 40,
            "fact:tow_length_m": 300,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry                   | modality |
      | rule:24a_i:exceeds_200m |          |
      | rule:24a_ii_iv          |          |
      | rule:24a_v              |          |
      | rule:24d                |          |

  Scenario: 24(a)(v) tow-length boundary: towing 200.0 m by day
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:towing",
            "fact:position": "position:underway",
            "fact:length_m": 20,
            "fact:tow_length_m": 200,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry          | modality |
      | rule:24a_i     |          |
      | rule:24a_ii_iv |          |
      | rule:24d       |          |

  Scenario: 24(a)(v) tow-length boundary: towing 200.1 m by day
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:towing",
            "fact:position": "position:underway",
            "fact:length_m": 20,
            "fact:tow_length_m": 200.1,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry                   | modality |
      | rule:24a_i:exceeds_200m |          |
      | rule:24a_ii_iv          |          |
      | rule:24a_v              |          |
      | rule:24d                |          |

  Scenario: vessel being towed astern, tow 300 m, by day
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:activity": "activity:being_towed",
            "fact:position": "position:underway",
            "fact:length_m": 15,
            "fact:tow_length_m": 300,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry                 | modality |
      | rule:24e              |          |
      | rule:24e:exceeds_200m |          |

  Scenario: 24(e)(iii) tow-length boundary: being towed, tow 200.0 m, by day
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:activity": "activity:being_towed",
            "fact:position": "position:underway",
            "fact:length_m": 15,
            "fact:tow_length_m": 200,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:24e |          |

  Scenario: 24(e)(iii) tow-length boundary: being towed, tow 200.1 m, by day
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:activity": "activity:being_towed",
            "fact:position": "position:underway",
            "fact:length_m": 15,
            "fact:tow_length_m": 200.1,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry                 | modality |
      | rule:24e              |          |
      | rule:24e:exceeds_200m |          |

  Scenario: trawler 30 m making way by day
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:trawling",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 30,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry                | modality |
      | rule:26b_i           |          |
      | rule:26b_ii          |          |
      | rule:26b_iii         |          |
      | rule:26b_i:two_cones |          |

  Scenario: fishing other than trawling, gear out 200 m, not making way, by day
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:fishing",
            "fact:position": "position:underway",
            "fact:making_way": false,
            "fact:length_m": 12,
            "fact:gear_extent_m": 200,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry                | modality |
      | rule:26c_i           |          |
      | rule:26c_ii          |          |
      | rule:26c_i:two_cones |          |
      | rule:26c_ii:cone     |          |

  Scenario: 26(c)(ii) boundary: fishing, gear extent 150.0 m, by day
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:activity": "activity:fishing",
            "fact:position": "position:underway",
            "fact:gear_extent_m": 150,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry                | modality |
      | rule:26c_i           |          |
      | rule:26c_i:two_cones |          |

  Scenario: 26(c)(ii) boundary: fishing, gear extent 150.1 m, by day
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:activity": "activity:fishing",
            "fact:position": "position:underway",
            "fact:gear_extent_m": 150.1,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry                | modality |
      | rule:26c_i           |          |
      | rule:26c_ii          |          |
      | rule:26c_i:two_cones |          |
      | rule:26c_ii:cone     |          |

  Scenario: fishing at anchor, 30 m, by day
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:fishing",
            "fact:position": "position:anchored",
            "fact:length_m": 30,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry                | modality |
      | rule:26c_i           |          |
      | rule:30a             |          |
      | rule:30b             |          |
      | rule:30c             |          |
      | rule:26c_i:two_cones |          |
      | rule:30a:ball        |          |

  Scenario: fishing, aground, 30 m, by day: Rule 26 shapes are not shown aground
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:fishing",
            "fact:position": "position:aground",
            "fact:length_m": 30,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry       | modality |
      | rule:30d    |          |
      | rule:30d_i  |          |
      | rule:30d_ii |          |

  Scenario: not under command, making way, by day
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:nuc",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 40,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry        | modality |
      | rule:27a_i   |          |
      | rule:27a_iii |          |
      | rule:27a_ii  |          |

  Scenario: not under command, 10 m, drifting: 27(g) relief
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:nuc",
            "fact:position": "position:underway",
            "fact:making_way": false,
            "fact:length_m": 10
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry      | modality |
      | rule:27a_i |          |
      | rule:27g   |          |

  Scenario: not under command, 10 m, drifting, by day: 27(g) relief
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:nuc",
            "fact:position": "position:underway",
            "fact:making_way": false,
            "fact:length_m": 10,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry       | modality |
      | rule:27a_i  |          |
      | rule:27a_ii |          |
      | rule:27g    |          |

  Scenario: 27(g) boundary: not under command, 11.9 m
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:nuc",
            "fact:position": "position:underway",
            "fact:making_way": false,
            "fact:length_m": 11.9
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry      | modality |
      | rule:27a_i |          |
      | rule:27g   |          |

  Scenario: 27(g) boundary: not under command, 12.0 m
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:nuc",
            "fact:position": "position:underway",
            "fact:making_way": false,
            "fact:length_m": 12
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry      | modality |
      | rule:27a_i |          |

  Scenario: diving operations from a small vessel, 9 m: 27(g) excepts diving
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:diving",
            "fact:position": "position:underway",
            "fact:length_m": 9,
            "fact:time": "time:day",
            "fact:full_display_impracticable": true
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry       | modality |
      | rule:27b_i  |          |
      | rule:27e_i  |          |
      | rule:27b_ii |          |
      | rule:27e_ii |          |

  Scenario: diving from a 9 m vessel able to carry the 27(d) display: 27(g) does not except her
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:diving",
            "fact:position": "position:underway",
            "fact:length_m": 9,
            "fact:full_display_impracticable": false
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry      | modality |
      | rule:27b_i |          |

  Scenario: diving support vessel, 60 m, making way, obstruction to port: the full 27(d) display
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:diving",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 60,
            "fact:obstruction_exists": true,
            "fact:obstruction_side": "obstruction_side:port",
            "fact:full_display_impracticable": false
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry        | modality |
      | rule:27b_i   |          |
      | rule:27b_iii |          |
      | rule:27d     |          |

  Scenario: diving support vessel, 60 m, making way, no obstruction, by day: 27(b) via 27(d), no flag A
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:diving",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 60,
            "fact:obstruction_exists": false,
            "fact:full_display_impracticable": false,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry        | modality |
      | rule:27b_i   |          |
      | rule:27b_iii |          |
      | rule:27b_ii  |          |

  Scenario: restricted in ability to maneuver, at anchor, by day
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:ram",
            "fact:position": "position:anchored",
            "fact:length_m": 60,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry         | modality |
      | rule:27b_i    |          |
      | rule:27b_iv   |          |
      | rule:30a      |          |
      | rule:30c      |          |
      | rule:27b_ii   |          |
      | rule:30a:ball |          |

  Scenario: dredger, restricted, obstruction to port, making way, by day
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:ram_underwater",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 45,
            "fact:obstruction_exists": true,
            "fact:obstruction_side": "obstruction_side:port",
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry           | modality |
      | rule:27b_i      |          |
      | rule:27b_iii    |          |
      | rule:27d        |          |
      | rule:27b_ii     |          |
      | rule:27d:shapes |          |

  Scenario: mine clearance, underway, by day
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:mine",
            "fact:position": "position:underway",
            "fact:length_m": 60,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry                   | modality |
      | rule:27f                |          |
      | rule:27f:rule_23a_or_30 |          |
      | rule:27f:three_balls    |          |

  Scenario: mine clearance, 10 m, underway, by day: 27(g) lifts the greens and balls
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:mine",
            "fact:position": "position:underway",
            "fact:length_m": 10,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry                   | modality |
      | rule:27f                |          |
      | rule:27f:rule_23a_or_30 |          |
      | rule:27f:three_balls    |          |
      | rule:27g                |          |

  Scenario: mine clearance, at anchor, by day
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:mine",
            "fact:position": "position:anchored",
            "fact:length_m": 60,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry                   | modality |
      | rule:27f                |          |
      | rule:27f:rule_23a_or_30 |          |
      | rule:30a                |          |
      | rule:30c                |          |
      | rule:27f:three_balls    |          |
      | rule:30a:ball           |          |

  Scenario: constrained by draft, by day
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:cbd",
            "fact:position": "position:underway",
            "fact:length_m": 200,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry            | modality |
      | rule:28          |          |
      | rule:28:cylinder |          |

  Scenario: constrained by draft, at anchor, by day: the anchor ball alone
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:cbd",
            "fact:position": "position:anchored",
            "fact:length_m": 200,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry         | modality |
      | rule:30a      |          |
      | rule:30c      |          |
      | rule:30a:ball |          |

  Scenario: on pilotage duty, underway, by day: no shape
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:pilot",
            "fact:position": "position:underway",
            "fact:length_m": 20,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:29a |          |

  Scenario: anchored, 11.6 m, by day
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:none",
            "fact:position": "position:anchored",
            "fact:length_m": 11.6,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry         | modality |
      | rule:30a      |          |
      | rule:30b      |          |
      | rule:30c      |          |
      | rule:30a:ball |          |

  Scenario: 30(e) boundary: anchored, clear of channel, 6.9 m, by day
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:position": "position:anchored",
            "fact:near_channel": false,
            "fact:length_m": 6.9,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry         | modality |
      | rule:30a      |          |
      | rule:30b      |          |
      | rule:30c      |          |
      | rule:30e      |          |
      | rule:30a:ball |          |

  Scenario: 30(e) boundary: anchored, clear of channel, 7.0 m, by day
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:position": "position:anchored",
            "fact:near_channel": false,
            "fact:length_m": 7,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry         | modality |
      | rule:30a      |          |
      | rule:30b      |          |
      | rule:30c      |          |
      | rule:30a:ball |          |

  Scenario: aground, 15 m, by day
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:aground",
            "fact:length_m": 15,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry       | modality |
      | rule:30d    |          |
      | rule:30d_i  |          |
      | rule:30d_ii |          |

  Scenario: aground, 10 m, by day: 30(f) relief from the three balls; no shape at all
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:aground",
            "fact:length_m": 10,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:30d |          |

  Scenario: 30(d)(ii) boundary: aground, 11.9 m, by day
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:position": "position:aground",
            "fact:length_m": 11.9,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:30d |          |

  Scenario: 30(d)(ii) boundary: aground, 12.0 m, by day
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:position": "position:aground",
            "fact:length_m": 12,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry       | modality |
      | rule:30d    |          |
      | rule:30d_i  |          |
      | rule:30d_ii |          |

  Scenario: yacht 11.6 m moored alongside a quay by day: nothing
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:moored",
            "fact:on_mooring_buoy": false,
            "fact:length_m": 11.6,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry | modality |

  Scenario: 20(c): trawler 30 m by day in restricted visibility -- the lights stay shall, the cones stay shall
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:trawling",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 30,
            "fact:time": "time:day",
            "fact:visibility": "visibility:restricted"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry                | modality       |
      | rule:26b_i           | modality:shall |
      | rule:26b_ii          | modality:may   |
      | rule:26b_iii         | modality:shall |
      | rule:26b_i:two_cones | modality:shall |
      | rule:35a             | modality:shall |
      | rule:35c             | modality:shall |

  Scenario: 20(c): trawler 30 m by day in good visibility -- the lights become may, the cones stay shall (20(d))
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:trawling",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 30,
            "fact:time": "time:day",
            "fact:visibility": "visibility:good"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry                | modality       |
      | rule:26b_i           | modality:may   |
      | rule:26b_ii          | modality:may   |
      | rule:26b_iii         | modality:may   |
      | rule:26b_i:two_cones | modality:shall |

  Scenario: 20(c): trawler 30 m in good visibility, no time stated -- the night default is untouched
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:trawling",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 30,
            "fact:visibility": "visibility:good"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry        | modality       |
      | rule:26b_i   | modality:shall |
      | rule:26b_ii  | modality:may   |
      | rule:26b_iii | modality:shall |

  Scenario: Rule 35(a): power-driven 30 m making way in restricted visibility
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:visibility": "visibility:restricted",
            "fact:position": "position:underway",
            "fact:length_m": 30,
            "fact:making_way": true
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry           | modality |
      | rule:23a_i      |          |
      | rule:23a_ii     |          |
      | rule:23a_iii_iv |          |
      | rule:35a        |          |

  Scenario: Rule 35(b): the same vessel underway but stopped -- two prolonged blasts, not one
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:visibility": "visibility:restricted",
            "fact:position": "position:underway",
            "fact:length_m": 30,
            "fact:making_way": false
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry           | modality |
      | rule:23a_i      |          |
      | rule:23a_ii     |          |
      | rule:23a_iii_iv |          |
      | rule:35b        |          |

  Scenario: Rule 35(c): sailing vessel 15 m in restricted visibility
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:visibility": "visibility:restricted",
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:length_m": 15
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:25a |          |
      | rule:25b |          |
      | rule:25c |          |
      | rule:35c |          |

  Scenario: Rule 35(c): vessel towing 40 m in restricted visibility, making way
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:towing",
            "fact:visibility": "visibility:restricted",
            "fact:position": "position:underway",
            "fact:length_m": 40,
            "fact:making_way": true,
            "fact:tow_length_m": 100
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry          | modality |
      | rule:24a_i     |          |
      | rule:24a_ii_iv |          |
      | rule:35a       |          |
      | rule:35c       |          |
      | rule:24d       |          |

  Scenario: Rule 35(d): vessel engaged in fishing at anchor 30 m in restricted visibility
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:fishing",
            "fact:visibility": "visibility:restricted",
            "fact:position": "position:anchored",
            "fact:length_m": 30
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry            | modality |
      | rule:26c_i       |          |
      | rule:30a         |          |
      | rule:30b         |          |
      | rule:30c         |          |
      | rule:35d         |          |
      | rule:35g         |          |
      | rule:35g:warning |          |

  Scenario: Rule 35(e): the last vessel of a tow, manned, in restricted visibility
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:visibility": "visibility:restricted",
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:being_towed",
            "fact:position": "position:underway",
            "fact:length_m": 40,
            "fact:manned": true
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:24e |          |
      | rule:35e |          |

  Scenario: Rule 35(e): the same tow unmanned -- she sounds nothing
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:visibility": "visibility:restricted",
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:being_towed",
            "fact:position": "position:underway",
            "fact:length_m": 40,
            "fact:manned": false
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:24e |          |

  Scenario: Rule 35(f): composite unit making way in restricted visibility
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:pushing",
            "fact:visibility": "visibility:restricted",
            "fact:position": "position:underway",
            "fact:length_m": 60,
            "fact:making_way": true,
            "fact:composite_unit": true
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:24b |          |
      | rule:35a |          |
      | rule:35c |          |
      | rule:35f |          |

  Scenario: Rule 35(g): power-driven 30 m at anchor in restricted visibility -- bell, no gong
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:visibility": "visibility:restricted",
            "fact:position": "position:anchored",
            "fact:length_m": 30
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry            | modality |
      | rule:30a         |          |
      | rule:30b         |          |
      | rule:30c         |          |
      | rule:35g         |          |
      | rule:35g:warning |          |

  Scenario: Rule 35(g): 150 m at anchor in restricted visibility -- bell forward, gong aft
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:visibility": "visibility:restricted",
            "fact:position": "position:anchored",
            "fact:length_m": 150
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry            | modality |
      | rule:30a         |          |
      | rule:30c         |          |
      | rule:35g         |          |
      | rule:35g:gong    |          |
      | rule:35g:warning |          |

  Scenario: Rule 35(h): 30 m aground in restricted visibility -- three strokes either side of the bell
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:visibility": "visibility:restricted",
            "fact:position": "position:aground",
            "fact:length_m": 30
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry      | modality |
      | rule:30d   |          |
      | rule:30d_i |          |
      | rule:35h   |          |

  Scenario: Rule 35(h): 150 m aground in restricted visibility -- the gong is required too
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:visibility": "visibility:restricted",
            "fact:position": "position:aground",
            "fact:length_m": 150
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry         | modality |
      | rule:30d      |          |
      | rule:30d_i    |          |
      | rule:35h      |          |
      | rule:35h:gong |          |

  Scenario: Rule 35(i): 15 m at anchor in restricted visibility -- not obliged to ring the bell
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:visibility": "visibility:restricted",
            "fact:position": "position:anchored",
            "fact:length_m": 15
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry            | modality |
      | rule:30a         |          |
      | rule:30b         |          |
      | rule:30c         |          |
      | rule:35g         |          |
      | rule:35g:warning |          |
      | rule:35i         |          |

  Scenario: Rule 35(i): 20 m at anchor in restricted visibility -- the exemption stops here
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:visibility": "visibility:restricted",
            "fact:position": "position:anchored",
            "fact:length_m": 20
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry            | modality |
      | rule:30a         |          |
      | rule:30b         |          |
      | rule:30c         |          |
      | rule:35g         |          |
      | rule:35g:warning |          |

  Scenario: Rule 35(j): 8 m at anchor in restricted visibility -- exempt from all of (a) to (h)
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:visibility": "visibility:restricted",
            "fact:position": "position:anchored",
            "fact:length_m": 8
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry            | modality |
      | rule:30a         |          |
      | rule:30b         |          |
      | rule:30c         |          |
      | rule:35g         |          |
      | rule:35g:warning |          |
      | rule:35j         |          |

  Scenario: Rule 35(j): 12 m making way in restricted visibility -- the exemption stops here
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:visibility": "visibility:restricted",
            "fact:position": "position:underway",
            "fact:length_m": 12,
            "fact:making_way": true
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry           | modality |
      | rule:23a_i      |          |
      | rule:23a_ii     |          |
      | rule:23a_iii_iv |          |
      | rule:35a        |          |

  Scenario: Rule 35(k): pilot vessel on duty 20 m in restricted visibility
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:pilot",
            "fact:visibility": "visibility:restricted",
            "fact:position": "position:underway",
            "fact:length_m": 20,
            "fact:making_way": true
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:29a |          |
      | rule:35a |          |
      | rule:35k |          |

  Scenario: Rule 34(e): nearing a bend, good visibility -- one prolonged blast and no Rule 35 signal
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:visibility": "visibility:good",
            "fact:position": "position:underway",
            "fact:length_m": 30,
            "fact:making_way": true,
            "fact:nearing_obscured_bend": true
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry           | modality |
      | rule:23a_i      |          |
      | rule:23a_ii     |          |
      | rule:23a_iii_iv |          |
      | rule:34e        |          |

  Scenario: Rule 34(e): nearing a bend in restricted visibility -- both signals are due
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:visibility": "visibility:restricted",
            "fact:position": "position:underway",
            "fact:length_m": 30,
            "fact:making_way": true,
            "fact:nearing_obscured_bend": true
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry           | modality |
      | rule:23a_i      |          |
      | rule:23a_ii     |          |
      | rule:23a_iii_iv |          |
      | rule:35a        |          |
      | rule:34e        |          |

  Scenario: 27(c): towing astern, the tow severely restricts deviation, 40 m
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:towing",
            "fact:position": "position:underway",
            "fact:length_m": 40,
            "fact:tow_length_m": 150,
            "fact:tow_restricts_deviation": true
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry          | modality |
      | rule:24a_i     |          |
      | rule:24a_ii_iv |          |
      | rule:24d       |          |
      | rule:27c       |          |

  Scenario: 27(c): towing astern, the tow severely restricts deviation, 40 m, by day in good visibility
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:towing",
            "fact:position": "position:underway",
            "fact:length_m": 40,
            "fact:tow_length_m": 150,
            "fact:tow_restricts_deviation": true,
            "fact:time": "time:day",
            "fact:visibility": "visibility:good"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry           | modality       |
      | rule:24a_i      |                |
      | rule:24a_ii_iv  |                |
      | rule:24d        |                |
      | rule:27c        | modality:may   |
      | rule:27c:shapes | modality:shall |

  Scenario: 27(c) and 27(g): towing astern at 10 m, the tow severely restricts deviation
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:towing",
            "fact:position": "position:underway",
            "fact:length_m": 10,
            "fact:tow_length_m": 50,
            "fact:tow_restricts_deviation": true
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry          | modality |
      | rule:24a_i     |          |
      | rule:24a_ii_iv |          |
      | rule:24d       |          |
      | rule:27c       |          |
      | rule:27g       |          |

  Scenario: Rule 31: seaplane underway on the water, 15 m
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:length_m": 15,
            "fact:seaplane": true
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry           | modality |
      | rule:23a_i      |          |
      | rule:23a_ii     |          |
      | rule:23a_iii_iv |          |
      | rule:31         |          |

  Scenario: 24(f)(i): vessel pushed ahead, not part of a composite unit
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:activity": "activity:being_towed",
            "fact:position": "position:underway",
            "fact:length_m": 30,
            "fact:tow_rigidity": "tow_rigidity:pushed_ahead"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry      | modality |
      | rule:24e   |          |
      | rule:24f_i |          |

  Scenario: 24(f)(ii): vessel towed alongside
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:activity": "activity:being_towed",
            "fact:position": "position:underway",
            "fact:length_m": 30,
            "fact:tow_rigidity": "tow_rigidity:alongside"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry       | modality |
      | rule:24e    |          |
      | rule:24f_ii |          |

  Scenario: 24(e): a line tow stated explicitly reads as 24(e) alone
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:activity": "activity:being_towed",
            "fact:position": "position:underway",
            "fact:length_m": 30,
            "fact:tow_rigidity": "tow_rigidity:line"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:24e |          |

  Scenario: Inland 24(f)(i): vessel pushed ahead shows a special flashing light, US Inland
    Given the circumstances under "us/inland":
      """json
      {
        "self": {
          "fact": {
            "fact:activity": "activity:being_towed",
            "fact:position": "position:underway",
            "fact:length_m": 30,
            "fact:tow_rigidity": "tow_rigidity:pushed_ahead"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry                       | modality |
      | rule:24e                    |          |
      | rule:24f_i                  |          |
      | rule:24f_i:special_flashing |          |

  Scenario: Inland 24(f)(ii): vessel towed alongside shows a special flashing light, US Inland
    Given the circumstances under "us/inland":
      """json
      {
        "self": {
          "fact": {
            "fact:activity": "activity:being_towed",
            "fact:position": "position:underway",
            "fact:length_m": 30,
            "fact:tow_rigidity": "tow_rigidity:alongside"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry                        | modality |
      | rule:24e                     |          |
      | rule:24f_ii                  |          |
      | rule:24f_ii:special_flashing |          |

  Scenario: 24(g): partly submerged object, 10 m breadth, 50 m long
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:activity": "activity:being_towed",
            "fact:position": "position:underway",
            "fact:partly_submerged": true,
            "fact:length_m": 50,
            "fact:beam_m": 10
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry      | modality |
      | rule:24e   |          |
      | rule:24g   |          |
      | rule:24g_i |          |

  Scenario: 24(g)(ii) breadth boundary: 24.9 m
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:activity": "activity:being_towed",
            "fact:position": "position:underway",
            "fact:partly_submerged": true,
            "fact:length_m": 50,
            "fact:beam_m": 24.9
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry      | modality |
      | rule:24e   |          |
      | rule:24g   |          |
      | rule:24g_i |          |

  Scenario: 24(g)(i) dracone: 24.9 m, forward light excepted
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:activity": "activity:being_towed",
            "fact:position": "position:underway",
            "fact:partly_submerged": true,
            "fact:length_m": 50,
            "fact:beam_m": 24.9,
            "fact:dracone": true
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry              | modality |
      | rule:24e           |          |
      | rule:24g           |          |
      | rule:24g_i         |          |
      | rule:24g_i:dracone |          |

  Scenario: 24(g)(i) dracone: 25.0 m, no dracone exception
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:activity": "activity:being_towed",
            "fact:position": "position:underway",
            "fact:partly_submerged": true,
            "fact:length_m": 50,
            "fact:beam_m": 25,
            "fact:dracone": true
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry       | modality |
      | rule:24e    |          |
      | rule:24g    |          |
      | rule:24g_ii |          |

  Scenario: 24(g)(ii) breadth boundary: 25.0 m
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:activity": "activity:being_towed",
            "fact:position": "position:underway",
            "fact:partly_submerged": true,
            "fact:length_m": 50,
            "fact:beam_m": 25
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry       | modality |
      | rule:24e    |          |
      | rule:24g    |          |
      | rule:24g_ii |          |

  Scenario: 24(g)(iii) length boundary: 100.0 m
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:activity": "activity:being_towed",
            "fact:position": "position:underway",
            "fact:partly_submerged": true,
            "fact:length_m": 100,
            "fact:beam_m": 10
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry      | modality |
      | rule:24e   |          |
      | rule:24g   |          |
      | rule:24g_i |          |

  Scenario: 24(g)(iii) length boundary: 100.1 m
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:activity": "activity:being_towed",
            "fact:position": "position:underway",
            "fact:partly_submerged": true,
            "fact:length_m": 100.1,
            "fact:beam_m": 10
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry        | modality |
      | rule:24e     |          |
      | rule:24g     |          |
      | rule:24g_i   |          |
      | rule:24g_iii |          |

  Scenario: 24(g)(iv): partly submerged object by day, tow 200.0 m
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:activity": "activity:being_towed",
            "fact:position": "position:underway",
            "fact:partly_submerged": true,
            "fact:length_m": 50,
            "fact:beam_m": 10,
            "fact:tow_length_m": 200,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry       | modality |
      | rule:24e    |          |
      | rule:24g    |          |
      | rule:24g_i  |          |
      | rule:24g_iv |          |

  Scenario: 24(g)(iv): partly submerged object by day, tow 200.1 m
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:activity": "activity:being_towed",
            "fact:position": "position:underway",
            "fact:partly_submerged": true,
            "fact:length_m": 50,
            "fact:beam_m": 10,
            "fact:tow_length_m": 200.1,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry                    | modality |
      | rule:24e                 |          |
      | rule:24e:exceeds_200m    |          |
      | rule:24g                 |          |
      | rule:24g_i               |          |
      | rule:24g_iv              |          |
      | rule:24g_iv:exceeds_200m |          |

  Scenario: 24(h): towed vessel for which the 24(e) display is impracticable
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:activity": "activity:being_towed",
            "fact:position": "position:underway",
            "fact:length_m": 15,
            "fact:tow_display_impracticable": true
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:24e |          |
      | rule:24h |          |

  Scenario: Inland 24(g)(i): partly submerged object, 24.9 m breadth, US Inland
    Given the circumstances under "us/inland":
      """json
      {
        "self": {
          "fact": {
            "fact:activity": "activity:being_towed",
            "fact:position": "position:underway",
            "fact:partly_submerged": true,
            "fact:length_m": 50,
            "fact:beam_m": 24.9
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry      | modality |
      | rule:24e   |          |
      | rule:24g   |          |
      | rule:24g_i |          |

  Scenario: Inland 24(g)(i): dracone, 24.9 m breadth, shows both end lights, US Inland
    Given the circumstances under "us/inland":
      """json
      {
        "self": {
          "fact": {
            "fact:activity": "activity:being_towed",
            "fact:position": "position:underway",
            "fact:partly_submerged": true,
            "fact:length_m": 50,
            "fact:beam_m": 24.9,
            "fact:dracone": true
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry      | modality |
      | rule:24e   |          |
      | rule:24g   |          |
      | rule:24g_i |          |

  Scenario: Inland 24(g)(ii): partly submerged object, 25.0 m breadth, shows four lights, US Inland
    Given the circumstances under "us/inland":
      """json
      {
        "self": {
          "fact": {
            "fact:activity": "activity:being_towed",
            "fact:position": "position:underway",
            "fact:partly_submerged": true,
            "fact:length_m": 50,
            "fact:beam_m": 25
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry                          | modality |
      | rule:24e                       |          |
      | rule:24g                       |          |
      | rule:24g_ii:length_and_breadth |          |

  Scenario: 24(h): partly submerged object, 25.0 m breadth, for which the 24(g) display is impracticable
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:activity": "activity:being_towed",
            "fact:position": "position:underway",
            "fact:partly_submerged": true,
            "fact:length_m": 50,
            "fact:beam_m": 25,
            "fact:tow_display_impracticable": true
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry       | modality |
      | rule:24e    |          |
      | rule:24g    |          |
      | rule:24g_ii |          |
      | rule:24h    |          |

  Scenario: Inland 24(h): partly submerged object, 25.0 m breadth, for which the 24(g) display is impracticable, US Inland
    Given the circumstances under "us/inland":
      """json
      {
        "self": {
          "fact": {
            "fact:activity": "activity:being_towed",
            "fact:position": "position:underway",
            "fact:partly_submerged": true,
            "fact:length_m": 50,
            "fact:beam_m": 25,
            "fact:tow_display_impracticable": true
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry                          | modality |
      | rule:24e                       |          |
      | rule:24g                       |          |
      | rule:24g_ii:length_and_breadth |          |
      | rule:24h                       |          |
      | rule:24h:length_and_breadth    |          |

  Scenario: Inland 25(d)(i): 6.9 m sailing vessel may show an all-round white light in place of the torch, US Inland
    Given the circumstances under "us/inland":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:length_m": 6.9
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry                            | modality |
      | rule:25a                         |          |
      | rule:25b                         |          |
      | rule:25c                         |          |
      | rule:25d_i                       |          |
      | rule:25d_i:all_round_white_light |          |

  Scenario: Inland 25(d)(i): 7.0 m sailing vessel, US Inland
    Given the circumstances under "us/inland":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:length_m": 7
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry    | modality |
      | rule:25a |          |
      | rule:25b |          |
      | rule:25c |          |

  Scenario: Inland 25(d)(ii): 10 m vessel under oars may show an all-round white light in place of the torch, US Inland
    Given the circumstances under "us/inland":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:oars",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:length_m": 10
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry                             | modality |
      | rule:25d_ii                       |          |
      | rule:25d_ii:all_round_white_light |          |

  Scenario: 25(e): motorsailing yacht 11.9 m by day, the cone is required
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:length_m": 11.9,
            "fact:motorsailing": true,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry           | modality       |
      | rule:23a_i      |                |
      | rule:23a_ii     |                |
      | rule:23a_iii_iv |                |
      | rule:23d_i      |                |
      | rule:25e        | modality:shall |

  Scenario: Inland 25(e): motorsailing yacht 11.9 m by day, the cone is optional, US Inland
    Given the circumstances under "us/inland":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:length_m": 11.9,
            "fact:motorsailing": true,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry                       | modality     |
      | rule:23a_i                  |              |
      | rule:23a_ii                 |              |
      | rule:23a_iii_iv             |              |
      | rule:23d                    |              |
      | rule:25e:optional_under_12m | modality:may |

  Scenario: 25(e): motorsailing yacht 12.0 m by day, the cone is required
    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:length_m": 12,
            "fact:motorsailing": true,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry           | modality       |
      | rule:23a_i      |                |
      | rule:23a_ii     |                |
      | rule:23a_iii_iv |                |
      | rule:25e        | modality:shall |

  Scenario: Inland 25(e): motorsailing yacht 12.0 m by day, the cone is required, US Inland
    Given the circumstances under "us/inland":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:length_m": 12,
            "fact:motorsailing": true,
            "fact:time": "time:day"
          }
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then self's signals are exactly:
      | entry                       | modality       |
      | rule:23a_i                  |                |
      | rule:23a_ii                 |                |
      | rule:23a_iii_iv             |                |
      | rule:25e:optional_under_12m | modality:shall |
