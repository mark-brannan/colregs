# Generated from fixtures/situation-fixtures.json by scripts/gherkin.mjs; edit the JSON, not this file.
Feature: evaluate
  Situations and the applicability entry ids that apply to each, under the International rules. The two-subject sibling of applicability-fixtures.json, which is untouched and stays the one-subject contract (REQ-VERIFY-1, REQ-CAT-5). A situation addresses each vessel's facts through the subject namespace of docs/identifiers.md: <subject>:<class>:<key>, subject in {self, other, pair}.

  Scenario: crossing: self power-driven, other fine on the starboard bow
    Two power-driven vessels in sight of one another, other bearing 040 relative at 3 nm on a steady bearing and crossing right to left ahead. Self has the other on her own starboard side, so self is the give-way vessel under Rule 15 and Rule 16 governs the action; the other is stand-on under Rule 17. Rule 15 is not transcribed yet, so this asserts nothing. Binding since Rules 7(d), 13, 14 and 15 landed: rule:15a:crossing is the encounter, rule:15a:keep_out_of_the_way is the role, rule:7d_i is the steady bearing, and rule:8f_iii is Rule 8(f)(iii) denying the stand-on vessel any privilege from a shall-not-impede duty she is not owed. Rules 16 and 17 are `category:conduct` and are still not modelled.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 15
          },
          "kin": {
            "kin:position": {
              "latitude": 50,
              "longitude": -1.4
            },
            "kin:heading_deg": 0,
            "kin:sog_kn": 12,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:yacht"
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 40
            },
            "geo": {
              "geo:rel_bearing_deg": 280,
              "geo:bearing_change_deg_min": 0,
              "geo:cpa_m": 1,
              "geo:tcpa_s": 1023,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 40,
            "range_nm": 3,
            "kin": {
              "kin:position": {
                "latitude": 50.0383,
                "longitude": -1.35
              },
              "kin:heading_deg": 300,
              "kin:sog_kn": 7.83,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:cargo"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry                        | modality |
      | rule:4                       |          |
      | rule:11                      |          |
      | rule:7d_i                    |          |
      | rule:8f_iii                  |          |
      | rule:15a:crossing            |          |
      | rule:15a:keep_out_of_the_way |          |

  Scenario: narrow channel: head-on round a bend, bank 100 m to starboard
    The R1 illustration of ADR 0005 sec. 5 and the proposal's sec. 4. Self keeps to the starboard side of a narrow channel per Rule 9(a); a vessel cuts the bend and is head-on at 800 m. Rule 14(a) requires each to alter to starboard, and the bank is 100 m to starboard of self. Every compliant plan grounds or collides; a port alteration passes starboard-to-starboard and breaches 14(a). The value of the case here is not the region finding, which belongs to colregs-engine -- it is that the situation record can carry it at all. Binding now: `pair:env:narrow_channel` is the fact the recorded gap asked for and rule:14b is the classification. Neither 9(b) nor 9(c) applies from self's side -- she is 24 m and power-driven -- so the narrow channel changes no entry here and is stated because it is true, not to select one. Recast on a steady bearing when the consistency check landed (Q-48): the other now bears 357 relative, three degrees on self's port bow, and has self 3.6 degrees on her own starboard bow, which at 12 and 10 knots is a collision course. The 3/8 starboard-to-starboard pair the case opened with passed at 74 m with the bearing changing four and a half degrees a minute, and no positive speeds make it steady -- two vessels each with the other to starboard are never on a collision course. The dilemma is unchanged: a starboard alteration is into the bank.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 24
          },
          "kin": {
            "kin:position": {
              "latitude": 50,
              "longitude": -1.4
            },
            "kin:heading_deg": 90,
            "kin:sog_kn": 12,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:ferry"
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 18
            },
            "geo": {
              "geo:rel_bearing_deg": 3.6,
              "geo:bearing_change_deg_min": 0,
              "geo:cpa_m": 0,
              "geo:tcpa_s": 71,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 357,
            "range_nm": 0.4319654427645788,
            "kin": {
              "kin:position": {
                "latitude": 50.00038,
                "longitude": -1.38882
              },
              "kin:heading_deg": 263.4,
              "kin:sog_kn": 10,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:unknown"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ],
        "conditions": {
          "env:narrow_channel": true,
          "env:traffic_lane": false
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry       | modality |
      | rule:4      |          |
      | rule:11     |          |
      | rule:7d_i   |          |
      | rule:8f_iii |          |
      | rule:14b    |          |

  Scenario: 13(d) latch: an overtaking whose bearing has drawn out to a crossing
    Self came up on the other vessel from abaft her beam and is overtaking. The bearing has since drawn out: self now bears 250 relative from the other, just outside Rule 13(b)'s 112.5-247.5 sector, so the instantaneous geometry alone would reclassify this as a crossing with the other vessel give-way. Rule 13(d) forbids exactly that, and self:hist:was_overtaking is the fact that carries it. This is the case that makes history a class rather than a note. Binding: rule:13d holds the classification at overtaking on the strength of the latch alone, and rule:15a:crossing is absent -- not because the geometry excludes it, which it does not, but because its `self:hist:was_overtaking: false` gate does. That absence is the whole content of 13(d). The pair numbers were re-derived from the kinematics when the consistency check landed (Q-48): at 400 m abeam with five knots between them the bearing is changing at 24 degrees a minute and the closest approach is already past, so 7(d)(i)'s steady-bearing ground is not available and `rule:7d_i` left the expectation. `geo:risk_of_collision` is a supplied judgement and stays true -- nothing in this package may deny a risk, and 13(d) does not read one.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 30
          },
          "kin": {
            "kin:position": {
              "latitude": 50,
              "longitude": -1.4
            },
            "kin:heading_deg": 20,
            "kin:sog_kn": 14,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:cargo"
          },
          "hist": {
            "hist:was_overtaking": true,
            "hist:latched_at_s": 420
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 22
            },
            "geo": {
              "geo:rel_bearing_deg": 250,
              "geo:bearing_change_deg_min": 24.51,
              "geo:cpa_m": 350,
              "geo:tcpa_s": -60,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 90,
            "range_nm": 0.2159827213822894,
            "kin": {
              "kin:position": {
                "latitude": 49.99877,
                "longitude": -1.39475
              },
              "kin:heading_deg": 40,
              "kin:sog_kn": 9,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:fishing"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry       | modality |
      | rule:4      |          |
      | rule:11     |          |
      | rule:8f_iii |          |
      | rule:13a    |          |
      | rule:13d    |          |

  @illustrative
  Scenario: 19(d)(i) fact reachability: an overtaking latch, out of sight
    The `13(d)` latch case above with `pair:geo:in_sight` flipped to `false` and self's latch already set. No Rule 19 entry exists yet to read it, so `expect` is empty; the Q-49 test reads the fact directly.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 30
          },
          "kin": {
            "kin:position": {
              "latitude": 50,
              "longitude": -1.4
            },
            "kin:heading_deg": 20,
            "kin:sog_kn": 14,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:cargo"
          },
          "hist": {
            "hist:was_overtaking": true,
            "hist:latched_at_s": 420
          }
        },
        "others": [
          {
            "detected": {
              "radar": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 22
            },
            "geo": {
              "geo:rel_bearing_deg": 250,
              "geo:bearing_change_deg_min": 24.51,
              "geo:cpa_m": 350,
              "geo:tcpa_s": -60,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 90,
            "range_nm": 0.2159827213822894,
            "kin": {
              "kin:position": {
                "latitude": 49.99877,
                "longitude": -1.39475
              },
              "kin:heading_deg": 40,
              "kin:sog_kn": 9,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:fishing"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry | modality |

  Scenario: 18 matrix: self power-driven, other power-driven, in sight
    Self is power-driven; the other vessel is power-driven. Both underway and in sight of one another.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 40
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 40
            },
            "geo": {}
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry   | modality |
      | rule:11 |          |
      | rule:4  |          |

  Scenario: 18 matrix: self power-driven, other sailing, in sight
    Self is power-driven; the other vessel is sailing. Both underway and in sight of one another.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 40
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:sail",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 12
            },
            "geo": {},
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry       | modality |
      | rule:11     |          |
      | rule:18a_iv |          |
      | rule:4      |          |

  Scenario: 18 matrix: self power-driven, other fishing (power), in sight
    Self is power-driven; the other vessel is fishing (power). Both underway and in sight of one another.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 40
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:fishing",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 18
            },
            "geo": {},
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry        | modality |
      | rule:11      |          |
      | rule:18a_iii |          |
      | rule:4       |          |

  Scenario: 18 matrix: self power-driven, other not under command, in sight
    Self is power-driven; the other vessel is not under command. Both underway and in sight of one another.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 40
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:nuc",
              "fact:position": "position:underway",
              "fact:making_way": false,
              "fact:length_m": 60
            },
            "geo": {},
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry      | modality |
      | rule:11    |          |
      | rule:18a_i |          |
      | rule:4     |          |

  Scenario: 18 matrix: self power-driven, other restricted in her ability to manoeuvre, in sight
    Self is power-driven; the other vessel is restricted in her ability to manoeuvre. Both underway and in sight of one another.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 40
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:ram",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 80
            },
            "geo": {},
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry       | modality |
      | rule:11     |          |
      | rule:18a_ii |          |
      | rule:4      |          |

  Scenario: 18 matrix: self power-driven, other constrained by her draught, in sight
    Self is power-driven; the other vessel is constrained by her draught. Both underway and in sight of one another.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 40
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:cbd",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 220
            },
            "geo": {}
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry      | modality                      |
      | rule:11    |                               |
      | rule:18d_i | modality:shall-if-practicable |
      | rule:4     |                               |

  Scenario: 18 matrix: self sailing, other power-driven, in sight
    Self is sailing; the other vessel is power-driven. Both underway and in sight of one another.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 12
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 40
            },
            "geo": {}
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry   | modality |
      | rule:11 |          |
      | rule:4  |          |

  Scenario: 18 matrix: self sailing, other sailing, in sight
    Self is sailing; the other vessel is sailing. Both underway and in sight of one another.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 12
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:sail",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 12
            },
            "geo": {}
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry   | modality |
      | rule:11 |          |
      | rule:4  |          |

  Scenario: 18 matrix: self sailing, other fishing (power), in sight
    Self is sailing; the other vessel is fishing (power). Both underway and in sight of one another.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 12
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:fishing",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 18
            },
            "geo": {},
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry        | modality |
      | rule:11      |          |
      | rule:18b_iii |          |
      | rule:4       |          |

  Scenario: 18 matrix: self sailing, other not under command, in sight
    Self is sailing; the other vessel is not under command. Both underway and in sight of one another.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 12
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:nuc",
              "fact:position": "position:underway",
              "fact:making_way": false,
              "fact:length_m": 60
            },
            "geo": {},
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry      | modality |
      | rule:11    |          |
      | rule:18b_i |          |
      | rule:4     |          |

  Scenario: 18 matrix: self sailing, other restricted in her ability to manoeuvre, in sight
    Self is sailing; the other vessel is restricted in her ability to manoeuvre. Both underway and in sight of one another.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 12
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:ram",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 80
            },
            "geo": {},
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry       | modality |
      | rule:11     |          |
      | rule:18b_ii |          |
      | rule:4      |          |

  Scenario: 18 matrix: self sailing, other constrained by her draught, in sight
    Self is sailing; the other vessel is constrained by her draught. Both underway and in sight of one another.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 12
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:cbd",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 220
            },
            "geo": {}
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry      | modality                      |
      | rule:11    |                               |
      | rule:18d_i | modality:shall-if-practicable |
      | rule:4     |                               |

  Scenario: 18 matrix: self fishing (power), other power-driven, in sight
    Self is fishing (power); the other vessel is power-driven. Both underway and in sight of one another.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:fishing",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 18
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 40
            },
            "geo": {}
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry   | modality |
      | rule:11 |          |
      | rule:4  |          |

  Scenario: 18 matrix: self fishing (power), other sailing, in sight
    Self is fishing (power); the other vessel is sailing. Both underway and in sight of one another.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:fishing",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 18
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:sail",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 12
            },
            "geo": {}
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry   | modality |
      | rule:11 |          |
      | rule:4  |          |

  Scenario: 18 matrix: self fishing (power), other fishing (power), in sight
    Self is fishing (power); the other vessel is fishing (power). Both underway and in sight of one another.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:fishing",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 18
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:fishing",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 18
            },
            "geo": {}
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry   | modality |
      | rule:11 |          |
      | rule:4  |          |

  Scenario: 18 matrix: self fishing (power), other not under command, in sight
    Self is fishing (power); the other vessel is not under command. Both underway and in sight of one another.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:fishing",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 18
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:nuc",
              "fact:position": "position:underway",
              "fact:making_way": false,
              "fact:length_m": 60
            },
            "geo": {},
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry      | modality                      |
      | rule:11    |                               |
      | rule:18c_i | modality:shall-if-practicable |
      | rule:4     |                               |

  Scenario: 18 matrix: self fishing (power), other restricted in her ability to manoeuvre, in sight
    Self is fishing (power); the other vessel is restricted in her ability to manoeuvre. Both underway and in sight of one another.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:fishing",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 18
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:ram",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 80
            },
            "geo": {},
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry       | modality                      |
      | rule:11     |                               |
      | rule:18c_ii | modality:shall-if-practicable |
      | rule:4      |                               |

  Scenario: 18 matrix: self fishing (power), other constrained by her draught, in sight
    Self is fishing (power); the other vessel is constrained by her draught. Both underway and in sight of one another.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:fishing",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 18
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:cbd",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 220
            },
            "geo": {}
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry      | modality                      |
      | rule:11    |                               |
      | rule:18d_i | modality:shall-if-practicable |
      | rule:4     |                               |

  Scenario: 18 matrix: self not under command, other power-driven, in sight
    Self is not under command: Rule 18 ranks her below nothing, so no paragraph of it applies to her and she carries no obligation here -- including against a vessel restricted in her ability to manoeuvre, which is the unordered pair at the top of the partial order.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:nuc",
            "fact:position": "position:underway",
            "fact:making_way": false,
            "fact:length_m": 60
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 40
            },
            "geo": {}
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry   | modality |
      | rule:11 |          |
      | rule:4  |          |

  Scenario: 18 matrix: self not under command, other sailing, in sight
    Self is not under command: Rule 18 ranks her below nothing, so no paragraph of it applies to her and she carries no obligation here -- including against a vessel restricted in her ability to manoeuvre, which is the unordered pair at the top of the partial order.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:nuc",
            "fact:position": "position:underway",
            "fact:making_way": false,
            "fact:length_m": 60
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:sail",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 12
            },
            "geo": {}
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry   | modality |
      | rule:11 |          |
      | rule:4  |          |

  Scenario: 18 matrix: self not under command, other fishing (power), in sight
    Self is not under command: Rule 18 ranks her below nothing, so no paragraph of it applies to her and she carries no obligation here -- including against a vessel restricted in her ability to manoeuvre, which is the unordered pair at the top of the partial order.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:nuc",
            "fact:position": "position:underway",
            "fact:making_way": false,
            "fact:length_m": 60
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:fishing",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 18
            },
            "geo": {}
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry   | modality |
      | rule:11 |          |
      | rule:4  |          |

  Scenario: 18 matrix: self not under command, other not under command, in sight
    Self is not under command: Rule 18 ranks her below nothing, so no paragraph of it applies to her and she carries no obligation here -- including against a vessel restricted in her ability to manoeuvre, which is the unordered pair at the top of the partial order.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:nuc",
            "fact:position": "position:underway",
            "fact:making_way": false,
            "fact:length_m": 60
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:nuc",
              "fact:position": "position:underway",
              "fact:making_way": false,
              "fact:length_m": 60
            },
            "geo": {}
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry   | modality |
      | rule:11 |          |
      | rule:4  |          |

  Scenario: 18 matrix: self not under command, other restricted in her ability to manoeuvre, in sight
    Self is not under command: Rule 18 ranks her below nothing, so no paragraph of it applies to her and she carries no obligation here -- including against a vessel restricted in her ability to manoeuvre, which is the unordered pair at the top of the partial order.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:nuc",
            "fact:position": "position:underway",
            "fact:making_way": false,
            "fact:length_m": 60
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:ram",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 80
            },
            "geo": {}
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry   | modality |
      | rule:11 |          |
      | rule:4  |          |

  Scenario: 18 matrix: self not under command, other constrained by her draught, in sight
    Self is not under command: Rule 18 ranks her below nothing, so no paragraph of it applies to her and she carries no obligation here -- including against a vessel restricted in her ability to manoeuvre, which is the unordered pair at the top of the partial order.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:nuc",
            "fact:position": "position:underway",
            "fact:making_way": false,
            "fact:length_m": 60
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:cbd",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 220
            },
            "geo": {}
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry   | modality |
      | rule:11 |          |
      | rule:4  |          |

  Scenario: 18 matrix: self restricted in her ability to manoeuvre, other power-driven, in sight
    Self is restricted in her ability to manoeuvre: nothing in Rule 18 is addressed to her, including against a vessel not under command. NUC and RAM are unordered.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:ram",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 80
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 40
            },
            "geo": {}
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry   | modality |
      | rule:11 |          |
      | rule:4  |          |

  Scenario: 18 matrix: self restricted in her ability to manoeuvre, other sailing, in sight
    Self is restricted in her ability to manoeuvre: nothing in Rule 18 is addressed to her, including against a vessel not under command. NUC and RAM are unordered.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:ram",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 80
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:sail",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 12
            },
            "geo": {}
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry   | modality |
      | rule:11 |          |
      | rule:4  |          |

  Scenario: 18 matrix: self restricted in her ability to manoeuvre, other fishing (power), in sight
    Self is restricted in her ability to manoeuvre: nothing in Rule 18 is addressed to her, including against a vessel not under command. NUC and RAM are unordered.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:ram",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 80
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:fishing",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 18
            },
            "geo": {}
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry   | modality |
      | rule:11 |          |
      | rule:4  |          |

  Scenario: 18 matrix: self restricted in her ability to manoeuvre, other not under command, in sight
    Self is restricted in her ability to manoeuvre: nothing in Rule 18 is addressed to her, including against a vessel not under command. NUC and RAM are unordered.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:ram",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 80
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:nuc",
              "fact:position": "position:underway",
              "fact:making_way": false,
              "fact:length_m": 60
            },
            "geo": {}
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry   | modality |
      | rule:11 |          |
      | rule:4  |          |

  Scenario: 18 matrix: self restricted in her ability to manoeuvre, other restricted in her ability to manoeuvre, in sight
    Self is restricted in her ability to manoeuvre: nothing in Rule 18 is addressed to her, including against a vessel not under command. NUC and RAM are unordered.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:ram",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 80
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:ram",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 80
            },
            "geo": {}
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry   | modality |
      | rule:11 |          |
      | rule:4  |          |

  Scenario: 18 matrix: self restricted in her ability to manoeuvre, other constrained by her draught, in sight
    Self is restricted in her ability to manoeuvre: nothing in Rule 18 is addressed to her, including against a vessel not under command. NUC and RAM are unordered.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:ram",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 80
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:cbd",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 220
            },
            "geo": {}
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry   | modality |
      | rule:11 |          |
      | rule:4  |          |

  Scenario: 18 matrix: self constrained by her draught, other power-driven, in sight
    Self is constrained by her draught; the other vessel is power-driven. Both underway and in sight of one another.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:cbd",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 220
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 40
            },
            "geo": {}
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry   | modality |
      | rule:11 |          |
      | rule:4  |          |

  Scenario: 18 matrix: self constrained by her draught, other sailing, in sight
    Self is constrained by her draught; the other vessel is sailing. Both underway and in sight of one another.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:cbd",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 220
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:sail",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 12
            },
            "geo": {},
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry       | modality |
      | rule:11     |          |
      | rule:18a_iv |          |
      | rule:4      |          |

  Scenario: 18 matrix: self constrained by her draught, other fishing (power), in sight
    Self is constrained by her draught; the other vessel is fishing (power). Both underway and in sight of one another.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:cbd",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 220
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:fishing",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 18
            },
            "geo": {},
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry        | modality |
      | rule:11      |          |
      | rule:18a_iii |          |
      | rule:4       |          |

  Scenario: 18 matrix: self constrained by her draught, other not under command, in sight
    Self is constrained by her draught; the other vessel is not under command. Both underway and in sight of one another.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:cbd",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 220
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:nuc",
              "fact:position": "position:underway",
              "fact:making_way": false,
              "fact:length_m": 60
            },
            "geo": {},
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry      | modality |
      | rule:11    |          |
      | rule:18a_i |          |
      | rule:4     |          |

  Scenario: 18 matrix: self constrained by her draught, other restricted in her ability to manoeuvre, in sight
    Self is constrained by her draught; the other vessel is restricted in her ability to manoeuvre. Both underway and in sight of one another.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:cbd",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 220
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:ram",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 80
            },
            "geo": {},
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry       | modality |
      | rule:11     |          |
      | rule:18a_ii |          |
      | rule:4      |          |

  Scenario: 18 matrix: self constrained by her draught, other constrained by her draught, in sight
    Self is constrained by her draught; the other vessel is constrained by her draught. Both underway and in sight of one another.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:cbd",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 220
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:cbd",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 220
            },
            "geo": {}
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry      | modality                      |
      | rule:11    |                               |
      | rule:18d_i | modality:shall-if-practicable |
      | rule:4     |                               |

  Scenario: 18 matrix: self fishing under sail, other not under command, in sight
    18(c) does not distinguish propulsion: a fishing vessel under sail is ranked by 18(c)(i), not by 18(b)(i), and both would otherwise match. This is the case that makes self's activity list, not her propulsion, the discriminator.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:fishing",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 16
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:nuc",
              "fact:position": "position:underway",
              "fact:making_way": false,
              "fact:length_m": 60
            },
            "geo": {},
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry      | modality                      |
      | rule:11    |                               |
      | rule:18c_i | modality:shall-if-practicable |
      | rule:4     |                               |

  Scenario: 18 matrix: self fishing under sail, other power-driven, in sight
    A fishing vessel under sail against an ordinary power-driven vessel: 18(a)(iii) gives the duty to the other vessel, so self carries none. The mirror of this case is the power-driven row.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:fishing",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 16
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 40
            },
            "geo": {}
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry   | modality |
      | rule:11 |          |
      | rule:4  |          |

  Scenario: scope: self power-driven, other not under command, NOT in sight
    The same facts as the in-sight matrix cell, with `pair:geo:in_sight` false. Section II falls away entirely -- 18(a)(i) does not apply -- and Rule 19 takes its place. This is the scope gate, asserted rather than described.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 40
          }
        },
        "others": [
          {
            "detected": {
              "radar": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:nuc",
              "fact:position": "position:underway",
              "fact:making_way": false,
              "fact:length_m": 60
            },
            "geo": {}
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry    | modality |
      | rule:19a |          |
      | rule:4   |          |

  Scenario: scope: self power-driven, other sailing, NOT in sight
    Section II is gated off; a sailing vessel gets no Rule 18 privilege from a vessel that cannot see her.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 40
          }
        },
        "others": [
          {
            "detected": {
              "radar": true
            },
            "fact": {
              "fact:propulsion": "propulsion:sail",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 12
            },
            "geo": {}
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry    | modality |
      | rule:19a |          |
      | rule:4   |          |

  Scenario: scope: self fishing, other restricted in her ability to manoeuvre, NOT in sight
    18(c)(ii) is Section II and falls away with it.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:fishing",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 18
          }
        },
        "others": [
          {
            "detected": {
              "radar": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:ram",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 80
            },
            "geo": {}
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry    | modality |
      | rule:19a |          |
      | rule:4   |          |

  Scenario: 8(f)(iii): risk of collision exists, and Rules 4-10 apply in any visibility
    Not in sight, so Section II is gone, but Rule 4 keeps Rules 4-10 alive and 8(f)(iii) is one of them. It confers no role on either subject, which is its whole content.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 40
          }
        },
        "others": [
          {
            "detected": {
              "radar": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:cbd",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 220
            },
            "geo": {
              "geo:risk_of_collision": true
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry       | modality |
      | rule:19a    |          |
      | rule:4      |          |
      | rule:8f_iii |          |

  Scenario: 13(a) overrides 18(a)(iv): self sailing and overtaking a power-driven vessel
    Self is a sailing vessel that came up on a power-driven vessel from abaft her beam, so `self:hist:was_overtaking` is latched. Read from self's side 13(a) makes her give-way. Read from the other vessel's side -- the swapped situation -- 18(a)(iv) would make the power-driven vessel give-way to a sailing vessel, and 13(a)'s rel:overrides is what resolves the pair. The conflict is only visible across the swap, because a two-subject entry is evaluated from self's side alone.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 12
          },
          "hist": {
            "hist:was_overtaking": true,
            "hist:latched_at_s": 300
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 40
            },
            "geo": {}
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry    | modality |
      | rule:11  |          |
      | rule:13a |          |
      | rule:4   |          |
      | rule:13d |          |

  Scenario: 18(f)(i): a WIG craft near the surface keeps clear of a power-driven vessel
    A WIG craft near the surface satisfies 18(a)'s predicate too -- she is a power-driven vessel underway -- and against an ordinary power-driven vessel no 18(a) entry fires, so 18(f)(i) stands alone.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 30,
            "fact:wig": true,
            "fact:wig_near_surface": true
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 40
            },
            "geo": {}
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry      | modality |
      | rule:11    |          |
      | rule:18f_i |          |
      | rule:4     |          |

  Scenario: 18(f)(i) overrides 18(a)(iv): a WIG craft near the surface and a sailing vessel
    Here both fire from self's side: 18(a)(iv) would make her give-way, 18(f)(i) makes her keep clear of all vessels. rule:18f_i's rel:overrides against rule:18a_iv is what stops that being two different roles for one subject in one situation.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 30,
            "fact:wig": true,
            "fact:wig_near_surface": true
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:sail",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 12
            },
            "geo": {},
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry       | modality |
      | rule:11     |          |
      | rule:18a_iv |          |
      | rule:18f_i  |          |
      | rule:4      |          |

  Scenario: 9(b) overrides 18(a)(iv): a sailing vessel in a narrow channel
    Outside a channel a power-driven vessel keeps out of the way of a sailing vessel. Inside one 9(b) reverses it: the sailing vessel shall not impede. Both halves of 9(b)'s disjunctive subject fire here because the vessel is also under 20 m.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 12
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 40,
              "fact:confined_to_channel": true
            },
            "geo": {}
          }
        ],
        "conditions": {
          "env:narrow_channel": true,
          "env:traffic_lane": false
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry   | modality                  |
      | rule:11 |                           |
      | rule:4  |                           |
      | rule:9b | modality:shall-not-impede |

  Scenario: 9(c) overrides 18(a)(iii): a fishing vessel in a narrow channel
    18(a)(iii) would make the power-driven vessel keep out of the way; 9(c) makes the fishing vessel not impede her. Read from the fishing vessel's side.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:fishing",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 18
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 40,
              "fact:confined_to_channel": true
            },
            "geo": {}
          }
        ],
        "conditions": {
          "env:narrow_channel": true,
          "env:traffic_lane": false
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry   | modality                  |
      | rule:11 |                           |
      | rule:4  |                           |
      | rule:9b | modality:shall-not-impede |
      | rule:9c | modality:shall-not-impede |

  Scenario: 10(i) overrides 18(a)(iii): a fishing vessel in a traffic separation scheme
    The traffic-lane twin of 9(c). `pair:env:traffic_lane` is the only fact that separates them.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:fishing",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 18
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 40,
              "fact:following_traffic_lane": true
            },
            "geo": {}
          }
        ],
        "conditions": {
          "env:narrow_channel": false,
          "env:traffic_lane": true
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry    | modality                  |
      | rule:10i | modality:shall-not-impede |
      | rule:10j | modality:shall-not-impede |
      | rule:11  |                           |
      | rule:4   |                           |

  Scenario: 10(j) overrides 18(a)(iv): a sailing vessel under 20 m in a traffic separation scheme
    10(j)'s object is narrower than 9(b)'s -- a power-driven vessel following a traffic lane -- so `other:fact:propulsion` is read. Both halves of the disjunctive subject fire.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 12
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 40,
              "fact:following_traffic_lane": true
            },
            "geo": {}
          }
        ],
        "conditions": {
          "env:narrow_channel": false,
          "env:traffic_lane": true
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry    | modality                  |
      | rule:10j | modality:shall-not-impede |
      | rule:11  |                           |
      | rule:4   |                           |

  Scenario: 9(b) length boundary: 19.9 m power-driven vessel in a narrow channel
    REQ-VERIFY-5: the `self:fact:length_m: {lt: 20}` disjunct of rule:9b's `any_of` subject, isolated from the `propulsion:sail` disjunct and from rule:18a_iv by keeping both vessels power-driven -- no other predicate fires, so only the length gate decides.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 19.9
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 40,
              "fact:confined_to_channel": true
            },
            "geo": {}
          }
        ],
        "conditions": {
          "env:narrow_channel": true,
          "env:traffic_lane": false
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry   | modality                  |
      | rule:11 |                           |
      | rule:4  |                           |
      | rule:9b | modality:shall-not-impede |

  Scenario: 9(b) length boundary: 20.0 m power-driven vessel in a narrow channel
    The other side of the same gate: at exactly 20 m, neither disjunct of rule:9b's subject holds, so rule:9b no longer applies and nothing else in this situation does either. `other:fact:confined_to_channel` stays true so length alone crosses the threshold.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 20
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 40,
              "fact:confined_to_channel": true
            },
            "geo": {}
          }
        ],
        "conditions": {
          "env:narrow_channel": true,
          "env:traffic_lane": false
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry   | modality |
      | rule:11 |          |
      | rule:4  |          |

  Scenario: 10(j) length boundary: 19.9 m power-driven vessel in a traffic separation scheme
    REQ-VERIFY-5: the twin gate, on rule:10j's `any_of` subject. Both vessels power-driven, other following the lane, so only the length disjunct decides.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 19.9
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 40,
              "fact:following_traffic_lane": true
            },
            "geo": {}
          }
        ],
        "conditions": {
          "env:narrow_channel": false,
          "env:traffic_lane": true
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry    | modality                  |
      | rule:11  |                           |
      | rule:4   |                           |
      | rule:10j | modality:shall-not-impede |

  Scenario: 10(j) length boundary: 20.0 m power-driven vessel in a traffic separation scheme
    The other side of the same gate: at exactly 20 m, neither disjunct holds and rule:10j no longer applies. `other:fact:following_traffic_lane` stays true so length alone crosses the threshold.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 20
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 40,
              "fact:following_traffic_lane": true
            },
            "geo": {}
          }
        ],
        "conditions": {
          "env:narrow_channel": false,
          "env:traffic_lane": true
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry   | modality |
      | rule:11 |          |
      | rule:4  |          |

  Scenario: 10(j) does not apply: a sailing vessel and another sailing vessel in a scheme
    The negative case for 10(j)'s `other:fact:propulsion` gate: the other vessel is not power-driven, so 10(j) does not fire and Rule 18 says nothing between two sailing vessels either. Rule 12 would, and is not modelled.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 12
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:sail",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 14
            },
            "geo": {}
          }
        ],
        "conditions": {
          "env:narrow_channel": false,
          "env:traffic_lane": true
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry   | modality |
      | rule:11 |          |
      | rule:4  |          |

  Scenario: 9(b) does not apply: the other vessel is not confined to the channel (Q-34)
    REQ-VERIFY-5's twin for a boolean gate rather than a threshold: same subjects and channel as the first 9(b) fixture, but the other vessel is not the paragraph's protected vessel, so `other:fact:confined_to_channel` alone decides and 9(b) does not fire.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 12
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 40,
              "fact:confined_to_channel": false
            },
            "geo": {}
          }
        ],
        "conditions": {
          "env:narrow_channel": true,
          "env:traffic_lane": false
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry   | modality |
      | rule:11 |          |
      | rule:4  |          |

  Scenario: 10(j) does not apply: the other vessel is not following the lane (Q-34)
    The traffic-lane twin of the 9(b) case above: same subjects and scheme as the 10(j) fixture, but the other vessel is not following it, so `other:fact:following_traffic_lane` alone decides.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 12
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 40,
              "fact:following_traffic_lane": false
            },
            "geo": {}
          }
        ],
        "conditions": {
          "env:narrow_channel": false,
          "env:traffic_lane": true
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry   | modality |
      | rule:11 |          |
      | rule:4  |          |

  Scenario: 27(c): other is towing in a way that severely restricts the pair, in sight
    The case Q-32 recorded as uncaught: a towing operation that severely restricts the towing vessel and her tow is restricted in her ability to manoeuvre by 27(c), so 18(a)(ii) applies -- but her `fact:activity` is `activity:towing` and no enumeration of the display axis reached her. `fact:rule18_class` decodes her to `rule18_class:ram` and the entry finds her.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 40
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:towing",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 60,
              "fact:tow_length_m": 300,
              "fact:tow_restricts_deviation": true
            },
            "geo": {},
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry       | modality |
      | rule:11     |          |
      | rule:18a_ii |          |
      | rule:4      |          |

  Scenario: 27(c): other is towing ordinarily, and Rule 18 does not rank her, in sight
    The other side of the same boolean, and the reason 27(c) needs one: most tows do not severely restrict the pair, and a tow that does not is an ordinary power-driven vessel under Rule 18. Without `fact:tow_restricts_deviation` the decode would have to choose one reading for every tow and would be wrong about most of them.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 40
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:towing",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 60,
              "fact:tow_length_m": 300,
              "fact:tow_restricts_deviation": false
            },
            "geo": {}
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry   | modality |
      | rule:11 |          |
      | rule:4  |          |

  Scenario: 27(c): other is being towed in a way that severely restricts the pair, in sight
    3(g)(vi) names "the towing vessel and her tow" together, and the tow carries her own fact record -- so this side of the pair needs its own fixture: `activity:being_towed` plus `fact:tow_restricts_deviation` on her own record decodes her to `rule18_class:ram` exactly as the towing vessel's does. Before this fixture the decode row only matched `activity:towing`, and the tow herself fell through to her propulsion undetected.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 40
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:being_towed",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 60,
              "fact:tow_restricts_deviation": true
            },
            "geo": {},
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry       | modality |
      | rule:11     |          |
      | rule:18a_ii |          |
      | rule:4      |          |

  Scenario: 13(b) edge: self bears exactly 112.5 from the other, and is not yet overtaking
    Self bears 112.5 relative from the other -- exactly 22.5 degrees abaft her beam, the forward edge of her sternlight arc. 13(b) says 'more than 22.5 degrees abaft her beam', so the edge itself is not an overtaking and the encounter is a crossing. The other bears 300 relative from self, on self's port bow, so self is the stand-on vessel and rule:15a:keep_out_of_the_way is absent from her side; it applies to the other vessel, which is the swapped situation and not what a fixture asserts.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 30
          },
          "kin": {
            "kin:heading_deg": 0,
            "kin:sog_kn": 12,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:cargo"
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 30
            },
            "geo": {
              "geo:rel_bearing_deg": 112.5,
              "geo:bearing_change_deg_min": 0,
              "geo:cpa_m": 2,
              "geo:tcpa_s": 2294,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 300,
            "range_nm": 1.079913606911447,
            "kin": {
              "kin:heading_deg": 7.5,
              "kin:sog_kn": 11.25,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:ferry"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry             | modality |
      | rule:4            |          |
      | rule:11           |          |
      | rule:7d_i         |          |
      | rule:8f_iii       |          |
      | rule:15a:crossing |          |

  Scenario: 13(b) edge: self bears 112.6 from the other, one tenth of a degree into the sector
    The same edge from the other side of it. A tenth of a degree further abaft the other's beam and the encounter is an overtaking: rule:13b classifies it and rule:13a lays the duty on self. rule:15a:crossing is excluded by the sector, not by a hand-written crossing sector, which is the property the partition test asserts over the whole circle.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 30
          },
          "kin": {
            "kin:heading_deg": 0,
            "kin:sog_kn": 14,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:cargo"
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 30
            },
            "geo": {
              "geo:rel_bearing_deg": 112.6,
              "geo:bearing_change_deg_min": 0,
              "geo:cpa_m": 0,
              "geo:tcpa_s": 183,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 350,
            "range_nm": 0.6479481641468683,
            "kin": {
              "kin:heading_deg": 57.4,
              "kin:sog_kn": 2.63,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:fishing"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry       | modality |
      | rule:4      |          |
      | rule:11     |          |
      | rule:7d_i   |          |
      | rule:8f_iii |          |
      | rule:13a    |          |
      | rule:13b    |          |

  Scenario: 13(b) edge: self bears exactly 247.5 from the other, the mirror of the same edge
    The port-quarter edge, 112.5 degrees the other way round. Not overtaking, so a crossing; and the other bears 010 relative from self, on her starboard bow, so self is the give-way vessel. Self is inside the head-on cone and the other is not, which is why rule:14b does not apply: 14(b) is a statement about both aspects, and the `any_of` that negates it needs only one of them outside.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 30
          },
          "kin": {
            "kin:heading_deg": 0,
            "kin:sog_kn": 14,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:cargo"
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 30
            },
            "geo": {
              "geo:rel_bearing_deg": 247.5,
              "geo:bearing_change_deg_min": 0,
              "geo:cpa_m": 0,
              "geo:tcpa_s": 183,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 10,
            "range_nm": 0.6479481641468683,
            "kin": {
              "kin:heading_deg": 302.5,
              "kin:sog_kn": 2.63,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:fishing"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry                        | modality |
      | rule:4                       |          |
      | rule:11                      |          |
      | rule:7d_i                    |          |
      | rule:8f_iii                  |          |
      | rule:15a:crossing            |          |
      | rule:15a:keep_out_of_the_way |          |

  Scenario: 13(b) edge: self bears 247.4 from the other, one tenth of a degree into the sector
    The mirror of the 112.6 case. Overtaking, and the give-way entry that applied a tenth of a degree away is gone -- the two sit either side of one number, which is the point of declaring it once.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 30
          },
          "kin": {
            "kin:heading_deg": 0,
            "kin:sog_kn": 14,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:cargo"
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 30
            },
            "geo": {
              "geo:rel_bearing_deg": 247.4,
              "geo:bearing_change_deg_min": 0,
              "geo:cpa_m": 0,
              "geo:tcpa_s": 183,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 10,
            "range_nm": 0.6479481641468683,
            "kin": {
              "kin:heading_deg": 302.6,
              "kin:sog_kn": 2.63,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:fishing"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry       | modality |
      | rule:4      |          |
      | rule:11     |          |
      | rule:7d_i   |          |
      | rule:8f_iii |          |
      | rule:13a    |          |
      | rule:13b    |          |

  Scenario: 13(b): self is the vessel being overtaken, and the encounter is still an overtaking
    The other bears 200 relative from self and is coming up fast on self's port quarter. The aspect is 005 -- self is nearly ahead of the other -- and reading aspect alone would have made this a crossing on self's side and an overtaking on the other's, one encounter with two names. rule:13b reads the sector on either subject, which stops that. rule:13a is correctly absent: self is not the vessel that keeps out of the way.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 30
          },
          "kin": {
            "kin:heading_deg": 0,
            "kin:sog_kn": 3,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:fishing"
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 30
            },
            "geo": {
              "geo:rel_bearing_deg": 5,
              "geo:bearing_change_deg_min": 0,
              "geo:cpa_m": 0,
              "geo:tcpa_s": 196,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 200,
            "range_nm": 0.48596112311015116,
            "kin": {
              "kin:heading_deg": 15,
              "kin:sog_kn": 11.8,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:cargo"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry       | modality |
      | rule:4      |          |
      | rule:11     |          |
      | rule:7d_i   |          |
      | rule:8f_iii |          |
      | rule:13b    |          |

  Scenario: 14 edge: both aspects exactly one point, the widest head-on the constant admits
    Self bears 348.75 relative from the other and the other bears 011.25 from self -- both exactly at `head_on_half_angle_deg`, one point of the compass. The cone is closed at the edge, so this is a head-on situation. Courses are 000 and 202.5, twenty-two and a half degrees off reciprocal, which is the widest pair the pencilled constant admits and the fixture that will change if the constant does.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 30
          },
          "kin": {
            "kin:heading_deg": 0,
            "kin:sog_kn": 12,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:ferry"
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 30
            },
            "geo": {
              "geo:rel_bearing_deg": 348.75,
              "geo:bearing_change_deg_min": 0,
              "geo:cpa_m": 0,
              "geo:tcpa_s": 124,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 11.25,
            "range_nm": 0.8099352051835853,
            "kin": {
              "kin:heading_deg": 202.5,
              "kin:sog_kn": 12,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:ferry"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry       | modality |
      | rule:4      |          |
      | rule:11     |          |
      | rule:7d_i   |          |
      | rule:8f_iii |          |
      | rule:14b    |          |

  Scenario: 14 edge: one twentieth of a degree wider, and the same situation is a crossing
    Self's bearing of the other moves from 11.25 to 11.3 and nothing else changes. The head-on cone no longer holds on both subjects, so rule:14b is gone and rule:15a:crossing takes it -- the residual, with no bearing left unclassified between the two fixtures. Self has the other on her starboard side, so she is give-way.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 30
          },
          "kin": {
            "kin:heading_deg": 0,
            "kin:sog_kn": 12,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:ferry"
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 30
            },
            "geo": {
              "geo:rel_bearing_deg": 348.75,
              "geo:bearing_change_deg_min": 0,
              "geo:cpa_m": 0,
              "geo:tcpa_s": 124,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 11.3,
            "range_nm": 0.8099352051835853,
            "kin": {
              "kin:heading_deg": 202.55,
              "kin:sog_kn": 12.05,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:ferry"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry                        | modality |
      | rule:4                       |          |
      | rule:11                      |          |
      | rule:7d_i                    |          |
      | rule:8f_iii                  |          |
      | rule:15a:crossing            |          |
      | rule:15a:keep_out_of_the_way |          |

  Scenario: 7(d)(i) does not apply: the bearing is drawing out at three degrees a minute
    The same crossing geometry as the first fixture with the bearing opening at 3 deg/min, comfortably outside `appreciable_bearing_change_deg_min`. rule:7d_i is absent and every other entry is unchanged: risk of collision is a supplied fact and 7(d)(i) is a second ground for it, never the only one, which is why rule:15a:crossing and rule:8f_iii still apply.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 30
          },
          "kin": {
            "kin:heading_deg": 0,
            "kin:sog_kn": 12,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:cargo"
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 30
            },
            "geo": {
              "geo:rel_bearing_deg": 280,
              "geo:bearing_change_deg_min": -3.01,
              "geo:cpa_m": 3823,
              "geo:tcpa_s": 561,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 40,
            "range_nm": 3.239740820734341,
            "kin": {
              "kin:heading_deg": 300,
              "kin:sog_kn": 18.2,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:cargo"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry                        | modality |
      | rule:4                       |          |
      | rule:11                      |          |
      | rule:8f_iii                  |          |
      | rule:15a:crossing            |          |
      | rule:15a:keep_out_of_the_way |          |

  Scenario: no risk of collision: the geometry is a crossing and Section II classifies nothing
    The same bearings again with `geo:risk_of_collision` false. Rules 14 and 15 both open on risk of collision, so neither the encounter type nor the role survives its absence, and the pair selects only the two scope entries. Rule 13 would have survived it -- 13(b) says nothing about risk -- which is why this case is a crossing geometry and not an overtaking one.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 30
          },
          "kin": {
            "kin:heading_deg": 0,
            "kin:sog_kn": 12,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:cargo"
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 30
            },
            "geo": {
              "geo:rel_bearing_deg": 280,
              "geo:bearing_change_deg_min": -3.01,
              "geo:cpa_m": 3823,
              "geo:tcpa_s": 561,
              "geo:risk_of_collision": false
            },
            "bearing_deg": 40,
            "range_nm": 3.239740820734341,
            "kin": {
              "kin:heading_deg": 300,
              "kin:sog_kn": 18.2,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:cargo"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry   | modality |
      | rule:4  |          |
      | rule:11 |          |

  Scenario: 12(a)(i): self on the port tack, the other on the starboard tack
    Two sailing vessels approaching with the wind on different sides. Self has it on the port side and keeps out of the way. No encounter type is produced: Rules 14 and 15 are both gated on two power-driven vessels and Rule 12 has no deeming paragraph of its own, so the pair carries a role and no classification. That is a finding about the Rules rather than a gap in the data -- Q-43.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 12
          },
          "kin": {
            "kin:heading_deg": 0,
            "kin:sog_kn": 6,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:yacht",
            "kin:wind_side": "wind_side:port"
          },
          "geo": {
            "geo:windward": false
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:sail",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 11
            },
            "geo": {
              "geo:rel_bearing_deg": 300,
              "geo:windward": true,
              "geo:bearing_change_deg_min": 0,
              "geo:cpa_m": 0,
              "geo:tcpa_s": 436,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 45,
            "range_nm": 0.8099352051835853,
            "kin": {
              "kin:heading_deg": 285,
              "kin:sog_kn": 4.9,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:yacht",
              "kin:wind_side": "wind_side:starboard"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry       | modality |
      | rule:4      |          |
      | rule:11     |          |
      | rule:7d_i   |          |
      | rule:8f_iii |          |
      | rule:12a_i  |          |

  Scenario: 12(a)(ii): both on the starboard tack, self to windward
    The wind on the same side for both, so the windward vessel keeps clear. `geo:windward` is antisymmetric and the fixture states both halves of it, which is what makes the swapped reading -- the other vessel is not give-way -- an assertion rather than an absence.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 12
          },
          "kin": {
            "kin:heading_deg": 0,
            "kin:sog_kn": 6,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:yacht",
            "kin:wind_side": "wind_side:starboard"
          },
          "geo": {
            "geo:windward": true
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:sail",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 11
            },
            "geo": {
              "geo:rel_bearing_deg": 300,
              "geo:windward": false,
              "geo:bearing_change_deg_min": 0,
              "geo:cpa_m": 0,
              "geo:tcpa_s": 436,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 45,
            "range_nm": 0.8099352051835853,
            "kin": {
              "kin:heading_deg": 285,
              "kin:sog_kn": 4.9,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:yacht",
              "kin:wind_side": "wind_side:starboard"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry       | modality |
      | rule:4      |          |
      | rule:11     |          |
      | rule:7d_i   |          |
      | rule:8f_iii |          |
      | rule:12a_ii |          |

  Scenario: 12(a)(iii): self on the port tack and the other's tack cannot be determined
    Self has the wind on the port side, sees a vessel to windward, and cannot tell which side that vessel has the wind on. `wind_side:unknown` is a declared value and not an absent fact, which is the only reason this paragraph is expressible at all: an absent fact satisfies nothing, so silence would have relieved self of the duty the paragraph exists to impose.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 12
          },
          "kin": {
            "kin:heading_deg": 0,
            "kin:sog_kn": 6,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:yacht",
            "kin:wind_side": "wind_side:port"
          },
          "geo": {
            "geo:windward": false
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:sail",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 11
            },
            "geo": {
              "geo:rel_bearing_deg": 300,
              "geo:windward": true,
              "geo:bearing_change_deg_min": 0,
              "geo:cpa_m": 0,
              "geo:tcpa_s": 436,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 45,
            "range_nm": 0.8099352051835853,
            "kin": {
              "kin:heading_deg": 285,
              "kin:sog_kn": 4.9,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:yacht",
              "kin:wind_side": "wind_side:unknown"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry        | modality |
      | rule:4       |          |
      | rule:11      |          |
      | rule:7d_i    |          |
      | rule:8f_iii  |          |
      | rule:12a_iii |          |

  Scenario: 12 does not apply: both on the starboard tack and self to leeward
    The exclusion case for all three of Rule 12. Same tack rules out 12(a)(i), self to leeward rules out 12(a)(ii), and the other's tack being known rules out 12(a)(iii). The leeward vessel is stand-on and the entry that says so is rule:12a_ii read on the swapped situation, which is why nothing appears here.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 12
          },
          "kin": {
            "kin:heading_deg": 0,
            "kin:sog_kn": 6,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:yacht",
            "kin:wind_side": "wind_side:starboard"
          },
          "geo": {
            "geo:windward": false
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:sail",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 11
            },
            "geo": {
              "geo:rel_bearing_deg": 300,
              "geo:windward": true,
              "geo:bearing_change_deg_min": 0,
              "geo:cpa_m": 0,
              "geo:tcpa_s": 436,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 45,
            "range_nm": 0.8099352051835853,
            "kin": {
              "kin:heading_deg": 285,
              "kin:sog_kn": 4.9,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:yacht",
              "kin:wind_side": "wind_side:starboard"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry       | modality |
      | rule:4      |          |
      | rule:11     |          |
      | rule:7d_i   |          |
      | rule:8f_iii |          |

  Scenario: 12 under 18(b)(iii): self fishing under sail on the port tack, the other a sailing vessel on the starboard tack
    The same crossing as the 12(a)(i) case, with self now engaged in fishing under sail. She is a sailing vessel by 3(c) -- her machinery is not in use -- so 12(a)(i) applies from her side and would make her give way, being on the port tack. She is also a vessel engaged in fishing by 3(d), so from the other vessel's side 18(b)(iii) applies and makes the other keep out of her way. Both are in force; Rule 18's opening words except Rules 9, 10 and 13 and not Rule 12, so rule:18b_iii carries rel:overrides against rule:12a_i and self resolves to stand-on. This fixture asserts applicability from self's side, which is rule:12a_i; the resolution is asserted by the pooled-roles tests, and before this PR self was simply outside Rule 12, which was Q-40's finding.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:fishing",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 16
          },
          "kin": {
            "kin:heading_deg": 0,
            "kin:sog_kn": 6,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:fishing",
            "kin:wind_side": "wind_side:port"
          },
          "geo": {
            "geo:windward": false
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:sail",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 11
            },
            "geo": {
              "geo:rel_bearing_deg": 300,
              "geo:windward": true,
              "geo:cpa_m": 0,
              "geo:tcpa_s": 436,
              "geo:bearing_change_deg_min": 0,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 45,
            "range_nm": 0.8099352051835853,
            "kin": {
              "kin:heading_deg": 285,
              "kin:sog_kn": 4.9,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:yacht",
              "kin:wind_side": "wind_side:starboard"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry       | modality |
      | rule:4      |          |
      | rule:11     |          |
      | rule:7d_i   |          |
      | rule:8f_iii |          |
      | rule:12a_i  |          |

  Scenario: 13 over 12: self overtaking a windward vessel on the same tack from dead astern
    Two sailing vessels on the starboard tack, self to leeward and coming up from dead astern at twice the other's speed. From self's side 13(a) and 13(b) apply and 12(a)(ii) does not -- self is not the windward vessel. From the other's side 12(a)(ii) does apply and would make her, the windward vessel, keep out of the way of self. 13(a) is 'notwithstanding anything contained in' the Rules of Part B Sections I and II, which is Rule 12 among others, so rule:13a carries rel:overrides against the three Rule 12 entries and the overtaken vessel resolves to stand-on. Steady bearing: dead ahead and dead astern, closing at three knots.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 12
          },
          "kin": {
            "kin:heading_deg": 0,
            "kin:sog_kn": 6,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:yacht",
            "kin:wind_side": "wind_side:starboard"
          },
          "geo": {
            "geo:windward": false
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:sail",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 11
            },
            "geo": {
              "geo:rel_bearing_deg": 180,
              "geo:windward": true,
              "geo:cpa_m": 0,
              "geo:tcpa_s": 324,
              "geo:bearing_change_deg_min": 0,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 0,
            "range_nm": 0.26997840172786175,
            "kin": {
              "kin:heading_deg": 0,
              "kin:sog_kn": 3,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:yacht",
              "kin:wind_side": "wind_side:starboard"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry       | modality |
      | rule:4      |          |
      | rule:11     |          |
      | rule:7d_i   |          |
      | rule:8f_iii |          |
      | rule:13a    |          |
      | rule:13b    |          |

  Scenario: 15 between two fishing vessels: both under power, the other on self's starboard side
    Two vessels engaged in fishing, both propelled by machinery, crossing in sight on a steady bearing at 1500 m. Rule 18 orders neither of them: 18(a) speaks for a power-driven vessel that is not herself ranked by Rule 18, and 18(c) ranks a fishing vessel only against a vessel not under command and one restricted in her ability to manoeuvre. So no Rule 18 norm is in force between this pair. 15(a)'s "two power-driven vessels" is 3(b), and a vessel engaged in fishing whose machinery is in use is a power-driven vessel, so Rule 15 is the only norm that assigns a role here: self has the other on her own starboard side and keeps out of the way, the other stands on. Before this PR `rule:15a:keep_out_of_the_way` negated the four Rule 18 ranks on both subjects, so neither vessel took a helm role and the pair was ungoverned -- which is the finding this fixture was written to record.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:fishing",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 26
          },
          "kin": {
            "kin:heading_deg": 0,
            "kin:sog_kn": 6,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:fishing"
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:fishing",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 22
            },
            "geo": {
              "geo:rel_bearing_deg": 300,
              "geo:cpa_m": 0,
              "geo:tcpa_s": 436,
              "geo:bearing_change_deg_min": 0,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 45,
            "range_nm": 0.8099352051835853,
            "kin": {
              "kin:heading_deg": 285,
              "kin:sog_kn": 4.9,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:fishing"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry                        | modality |
      | rule:4                       |          |
      | rule:11                      |          |
      | rule:7d_i                    |          |
      | rule:8f_iii                  |          |
      | rule:15a:crossing            |          |
      | rule:15a:keep_out_of_the_way |          |

  Scenario: 15 between NUC and RAM: both under power, and Rule 18 does not order them
    The same crossing with self not under command and the other restricted in her ability to manoeuvre, both propelled by machinery. Rule 18 is a partial order and these two are its unordered pair -- neither 18(a), whose subject is a vessel Rule 18 does not rank, nor 18(c), whose subject is a fishing vessel, reaches them -- which the partial-order test already pins. Both are power-driven vessels by 3(b), so 15(a) applies and self, having the other on her own starboard side, is the give-way vessel. That lays a helm duty on a vessel which by 3(f) is unable to manoeuvre as the Rules require, and the model records it rather than gating it away: Rule 2 is what answers it (ADR 0005 sec. 5), the same position `rule:12a_i` takes for two sailing vessels Rule 18 leaves unordered. Q-40.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:nuc",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 80
          },
          "kin": {
            "kin:heading_deg": 0,
            "kin:sog_kn": 6,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:cargo"
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:ram",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 65
            },
            "geo": {
              "geo:rel_bearing_deg": 300,
              "geo:cpa_m": 0,
              "geo:tcpa_s": 436,
              "geo:bearing_change_deg_min": 0,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 45,
            "range_nm": 0.8099352051835853,
            "kin": {
              "kin:heading_deg": 285,
              "kin:sog_kn": 4.9,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:cargo"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry                        | modality |
      | rule:4                       |          |
      | rule:11                      |          |
      | rule:7d_i                    |          |
      | rule:8f_iii                  |          |
      | rule:15a:crossing            |          |
      | rule:15a:keep_out_of_the_way |          |

  Scenario: 13(d) latch: 13(a)'s sector test suppressed on the newly-gaining vessel
    Self already holds 13(d)'s latch from an earlier overtaking. Since then the pair has closed again from the other direction: the other now sits dead astern of self, gaining at three knots -- 13(a)'s sector test, read on her geometry alone, would newly name her give-way too. The latch forbids it: only self, the latch-holder, gives way (Q-47).

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 28
          },
          "kin": {
            "kin:position": {
              "latitude": 50,
              "longitude": -1.4
            },
            "kin:heading_deg": 0,
            "kin:sog_kn": 10,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:cargo"
          },
          "hist": {
            "hist:was_overtaking": true,
            "hist:latched_at_s": 900
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 16
            },
            "geo": {
              "geo:rel_bearing_deg": 0,
              "geo:bearing_change_deg_min": 0,
              "geo:cpa_m": 0,
              "geo:tcpa_s": 324,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 180,
            "range_nm": 0.26997840172786175,
            "kin": {
              "kin:position": {
                "latitude": 49.995503,
                "longitude": -1.4
              },
              "kin:heading_deg": 0,
              "kin:sog_kn": 13,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:ferry"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry       | modality |
      | rule:4      |          |
      | rule:11     |          |
      | rule:7d_i   |          |
      | rule:8f_iii |          |
      | rule:13a    |          |
      | rule:13b    |          |
      | rule:13d    |          |

  Scenario: Q-58: Rule 18 give-way suppressed while the other side holds 13(d)'s overtaking history
    Self is a 28 m power-driven vessel underway, unranked by Rule 18. The other is restricted in her ability to manoeuvre, holds 13(d)'s overtaking history, and sits dead astern of self, gaining -- the geometry alone would satisfy 18(a)(ii) and still name self give-way. `rule:18a_ii` now also reads `other:hist:was_overtaking: false` and does not fire; 13(a) puts no role on self either, since self's own history is clear (Q-58).

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 28
          },
          "kin": {
            "kin:position": {
              "latitude": 50,
              "longitude": -1.4
            },
            "kin:heading_deg": 0,
            "kin:sog_kn": 10,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:cargo"
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:ram",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 16
            },
            "geo": {
              "geo:rel_bearing_deg": 0,
              "geo:bearing_change_deg_min": 0,
              "geo:cpa_m": 0,
              "geo:tcpa_s": 324,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 180,
            "range_nm": 0.26997840172786175,
            "kin": {
              "kin:position": {
                "latitude": 49.995503,
                "longitude": -1.4
              },
              "kin:heading_deg": 0,
              "kin:sog_kn": 13,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:ferry"
            },
            "hist": {
              "hist:was_overtaking": true,
              "hist:latched_at_s": 900
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry       | modality |
      | rule:4      |          |
      | rule:11     |          |
      | rule:7d_i   |          |
      | rule:8f_iii |          |
      | rule:13b    |          |
      | rule:13d    |          |

  Scenario: crossing: self power-driven, other fine on the port bow -- self is the stand-on vessel (ADR 0016)
    The mirror of the crossing above: the same two vessels, the other now bearing 320 relative at 3 nm on a steady bearing. The other has self on her starboard side, so self stands on under Rule 17 and the other gives way. No entry names self stand-on from her own seat; the role is rule:15a:keep_out_of_the_way read in the swapped frame, which is why this case states `roles` (ADR 0016, #141).

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 15
          },
          "kin": {
            "kin:heading_deg": 0,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:yacht",
            "kin:position": {
              "latitude": 50,
              "longitude": -1.4
            },
            "kin:sog_kn": 12
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 40
            },
            "geo": {
              "geo:rel_bearing_deg": 80,
              "geo:risk_of_collision": true,
              "geo:bearing_change_deg_min": 0,
              "geo:cpa_m": 1,
              "geo:tcpa_s": 1023
            },
            "bearing_deg": 320,
            "range_nm": 3,
            "kin": {
              "kin:heading_deg": 60,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:cargo",
              "kin:position": {
                "latitude": 50.0383,
                "longitude": -1.45
              },
              "kin:sog_kn": 7.83
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry             | modality |
      | rule:4            |          |
      | rule:11           |          |
      | rule:7d_i         |          |
      | rule:8f_iii       |          |
      | rule:15a:crossing |          |

  Scenario: 18(a)(i) over 15(a) across frames: self not under command, ordinary power vessel on self's starboard bow (ADR 0016)
    Self is not under command, under power, with an ordinary power-driven vessel crossing from her starboard bow. From self's seat Rule 15 alone applies and would make her give way; 18(a)(i) fires only from the other vessel's seat, and its rel:overrides against rule:15a:keep_out_of_the_way reaches across the frames. Pooled, self stands on and the other gives way. One-seat evaluation tells both to give way (#141).

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:nuc",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 30
          },
          "kin": {
            "kin:heading_deg": 0,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:cargo",
            "kin:sog_kn": 6
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 30
            },
            "geo": {
              "geo:rel_bearing_deg": 310,
              "geo:risk_of_collision": true,
              "geo:bearing_change_deg_min": -4.72,
              "geo:cpa_m": 795.4,
              "geo:tcpa_s": 265.9
            },
            "bearing_deg": 40,
            "range_nm": 1.079913606911447,
            "kin": {
              "kin:heading_deg": 270,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:cargo",
              "kin:sog_kn": 12
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry                        | modality |
      | rule:4                       |          |
      | rule:11                      |          |
      | rule:8f_iii                  |          |
      | rule:15a:crossing            |          |
      | rule:15a:keep_out_of_the_way |          |

  Scenario: 13(a) over 18(a)(iv) across frames: self power-driven, a sailing vessel overtaking her from the starboard quarter (ADR 0016)
    Self is an ordinary power-driven vessel making 3 knots; a sailing vessel comes up from 160 relative at 12 knots. From self's seat 18(a)(iv) applies and would make her keep out of the way; 13(a) fires only from the sailing vessel's seat, and its rel:overrides against rule:18a_iv reaches across the frames. Pooled, the overtaking vessel gives way and self stands on (ADR 0016, #141).

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 30
          },
          "kin": {
            "kin:heading_deg": 0,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:cargo",
            "kin:sog_kn": 3
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:sail",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 30
            },
            "geo": {
              "geo:rel_bearing_deg": 350,
              "geo:windward": true,
              "geo:risk_of_collision": true,
              "geo:bearing_change_deg_min": -0.94,
              "geo:cpa_m": 233.5,
              "geo:tcpa_s": 426.1
            },
            "bearing_deg": 160,
            "range_nm": 1.079913606911447,
            "kin": {
              "kin:heading_deg": 350,
              "kin:sog_kn": 12,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:yacht",
              "kin:wind_side": "wind_side:port"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry       | modality |
      | rule:4      |          |
      | rule:11     |          |
      | rule:7d_i   |          |
      | rule:8f_iii |          |
      | rule:13b    |          |
      | rule:18a_iv |          |

  Scenario: 34(a): the give-way vessel alters to starboard and says so
    The crossing above, one instant later: self puts her wheel over and 34(a) is due on the whistle at that instant, with 34(b) permitted on the manoeuvring light beside it. The act is stated by the helm, not derived -- no rate of turn appears in the predicate.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 15
          },
          "kin": {
            "kin:position": {
              "latitude": 50,
              "longitude": -1.4
            },
            "kin:heading_deg": 0,
            "kin:sog_kn": 12,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:yacht"
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          },
          "act": {
            "act:alter_course": "alter_course:starboard"
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 40
            },
            "geo": {
              "geo:rel_bearing_deg": 280,
              "geo:bearing_change_deg_min": 0,
              "geo:cpa_m": 1,
              "geo:tcpa_s": 1023,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 40,
            "range_nm": 3,
            "kin": {
              "kin:position": {
                "latitude": 50.0383,
                "longitude": -1.35
              },
              "kin:heading_deg": 300,
              "kin:sog_kn": 7.83,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:cargo"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry                        | modality |
      | rule:4                       |          |
      | rule:11                      |          |
      | rule:7d_i                    |          |
      | rule:8f_iii                  |          |
      | rule:15a:crossing            |          |
      | rule:15a:keep_out_of_the_way |          |
      | rule:34a:starboard           |          |
      | rule:34b:starboard           |          |

  Scenario: 34(a): two short blasts for a port alteration
    The same crossing with the helm the other way. Two short blasts, and two flashes if the manoeuvring light is fitted.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 15
          },
          "kin": {
            "kin:position": {
              "latitude": 50,
              "longitude": -1.4
            },
            "kin:heading_deg": 0,
            "kin:sog_kn": 12,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:yacht"
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          },
          "act": {
            "act:alter_course": "alter_course:port"
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 40
            },
            "geo": {
              "geo:rel_bearing_deg": 280,
              "geo:bearing_change_deg_min": 0,
              "geo:cpa_m": 1,
              "geo:tcpa_s": 1023,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 40,
            "range_nm": 3,
            "kin": {
              "kin:position": {
                "latitude": 50.0383,
                "longitude": -1.35
              },
              "kin:heading_deg": 300,
              "kin:sog_kn": 7.83,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:cargo"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry                        | modality |
      | rule:4                       |          |
      | rule:11                      |          |
      | rule:7d_i                    |          |
      | rule:8f_iii                  |          |
      | rule:15a:crossing            |          |
      | rule:15a:keep_out_of_the_way |          |
      | rule:34a:port                |          |
      | rule:34b:port                |          |

  Scenario: 34(a): three short blasts for astern propulsion
    Self takes the way off on her engines. Nothing kinematic marks this -- she may still be making way ahead -- which is why the act is a fact of its own rather than a reading of the rate of turn.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 15
          },
          "kin": {
            "kin:position": {
              "latitude": 50,
              "longitude": -1.4
            },
            "kin:heading_deg": 0,
            "kin:sog_kn": 12,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:yacht"
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          },
          "act": {
            "act:astern_propulsion": true
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 40
            },
            "geo": {
              "geo:rel_bearing_deg": 280,
              "geo:bearing_change_deg_min": 0,
              "geo:cpa_m": 1,
              "geo:tcpa_s": 1023,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 40,
            "range_nm": 3,
            "kin": {
              "kin:position": {
                "latitude": 50.0383,
                "longitude": -1.35
              },
              "kin:heading_deg": 300,
              "kin:sog_kn": 7.83,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:cargo"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry                        | modality |
      | rule:4                       |          |
      | rule:11                      |          |
      | rule:7d_i                    |          |
      | rule:8f_iii                  |          |
      | rule:15a:crossing            |          |
      | rule:15a:keep_out_of_the_way |          |
      | rule:34a:astern              |          |
      | rule:34b:astern              |          |

  Scenario: 34(b): a sailing vessel altering to starboard sounds nothing and may flash
    The other side of 34(a)'s propulsion gate. 34(a) is a power-driven vessel's whistle signal; 34(b)'s manoeuvring light is any vessel's, so a sailing vessel altering course in sight of another selects the light entry alone.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 15
          },
          "kin": {
            "kin:position": {
              "latitude": 50,
              "longitude": -1.4
            },
            "kin:heading_deg": 0,
            "kin:sog_kn": 12,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:yacht"
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          },
          "act": {
            "act:alter_course": "alter_course:starboard"
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 40
            },
            "geo": {
              "geo:rel_bearing_deg": 280,
              "geo:bearing_change_deg_min": 0,
              "geo:cpa_m": 1,
              "geo:tcpa_s": 1023,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 40,
            "range_nm": 3,
            "kin": {
              "kin:position": {
                "latitude": 50.0383,
                "longitude": -1.35
              },
              "kin:heading_deg": 300,
              "kin:sog_kn": 7.83,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:cargo"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry              | modality |
      | rule:4             |          |
      | rule:11            |          |
      | rule:8f_iii        |          |
      | rule:7d_i          |          |
      | rule:34b:starboard |          |

  Scenario: 34(c): overtaking intent outside a narrow channel signals nothing
    The other side of 34(c)'s place gate. The intent is stated and in sight, but 34(c) is scoped to a narrow channel or fairway and this encounter is in open water, so no signal is due.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 15
          },
          "kin": {
            "kin:position": {
              "latitude": 50,
              "longitude": -1.4
            },
            "kin:heading_deg": 0,
            "kin:sog_kn": 12,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:yacht"
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          },
          "act": {
            "act:overtake_intent": "overtake_intent:starboard"
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 40
            },
            "geo": {
              "geo:rel_bearing_deg": 280,
              "geo:bearing_change_deg_min": 0,
              "geo:cpa_m": 1,
              "geo:tcpa_s": 1023,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 40,
            "range_nm": 3,
            "kin": {
              "kin:position": {
                "latitude": 50.0383,
                "longitude": -1.35
              },
              "kin:heading_deg": 300,
              "kin:sog_kn": 7.83,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:cargo"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry                        | modality |
      | rule:4                       |          |
      | rule:11                      |          |
      | rule:7d_i                    |          |
      | rule:8f_iii                  |          |
      | rule:15a:crossing            |          |
      | rule:15a:keep_out_of_the_way |          |

  Scenario: 34(c)(i): two prolonged and one short -- I intend to overtake you on your starboard side
    The narrow channel above, with self intending to pass. 9(e)(i) is the paragraph 34(c)(i) is in compliance with; the signal is the announcement of the intention, not of the manoeuvre.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 24
          },
          "kin": {
            "kin:position": {
              "latitude": 50,
              "longitude": -1.4
            },
            "kin:heading_deg": 90,
            "kin:sog_kn": 12,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:ferry"
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          },
          "act": {
            "act:overtake_intent": "overtake_intent:starboard"
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 18
            },
            "geo": {
              "geo:rel_bearing_deg": 3.6,
              "geo:bearing_change_deg_min": 0,
              "geo:cpa_m": 0,
              "geo:tcpa_s": 71,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 357,
            "range_nm": 0.4319654427645788,
            "kin": {
              "kin:position": {
                "latitude": 50.00038,
                "longitude": -1.38882
              },
              "kin:heading_deg": 263.4,
              "kin:sog_kn": 10,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:unknown"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ],
        "conditions": {
          "env:narrow_channel": true,
          "env:traffic_lane": false
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry                | modality |
      | rule:4               |          |
      | rule:11              |          |
      | rule:7d_i            |          |
      | rule:8f_iii          |          |
      | rule:14b             |          |
      | rule:34c_i:starboard |          |

  Scenario: 34(c)(i): two prolonged and two short for the port side
    The same channel, the other side. The second short blast is the whole difference between the two signals.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 24
          },
          "kin": {
            "kin:position": {
              "latitude": 50,
              "longitude": -1.4
            },
            "kin:heading_deg": 90,
            "kin:sog_kn": 12,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:ferry"
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          },
          "act": {
            "act:overtake_intent": "overtake_intent:port"
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 18
            },
            "geo": {
              "geo:rel_bearing_deg": 3.6,
              "geo:bearing_change_deg_min": 0,
              "geo:cpa_m": 0,
              "geo:tcpa_s": 71,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 357,
            "range_nm": 0.4319654427645788,
            "kin": {
              "kin:position": {
                "latitude": 50.00038,
                "longitude": -1.38882
              },
              "kin:heading_deg": 263.4,
              "kin:sog_kn": 10,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:unknown"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ],
        "conditions": {
          "env:narrow_channel": true,
          "env:traffic_lane": false
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry           | modality |
      | rule:4          |          |
      | rule:11         |          |
      | rule:7d_i       |          |
      | rule:8f_iii     |          |
      | rule:14b        |          |
      | rule:34c_i:port |          |

  Scenario: 34(c)(ii): the vessel about to be overtaken agrees
    Self is the vessel ahead and agrees under 9(e)(i): prolonged, short, prolonged, short, in that order. Agreement is its own act -- a false value is not refusal, for which 34(c)(ii) prescribes no signal at all.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 24
          },
          "kin": {
            "kin:position": {
              "latitude": 50,
              "longitude": -1.4
            },
            "kin:heading_deg": 90,
            "kin:sog_kn": 12,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:ferry"
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          },
          "act": {
            "act:overtaking_agreement": true
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 18
            },
            "geo": {
              "geo:rel_bearing_deg": 3.6,
              "geo:bearing_change_deg_min": 0,
              "geo:cpa_m": 0,
              "geo:tcpa_s": 71,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 357,
            "range_nm": 0.4319654427645788,
            "kin": {
              "kin:position": {
                "latitude": 50.00038,
                "longitude": -1.38882
              },
              "kin:heading_deg": 263.4,
              "kin:sog_kn": 10,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:unknown"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ],
        "conditions": {
          "env:narrow_channel": true,
          "env:traffic_lane": false
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry       | modality |
      | rule:4      |          |
      | rule:11     |          |
      | rule:7d_i   |          |
      | rule:8f_iii |          |
      | rule:14b    |          |
      | rule:34c_ii |          |

  Scenario: 34(d): self is in doubt and sounds at least five short and rapid blasts
    The crossing with self unable to read the other's intentions. The act is the report of the doubt and the blasts are how it is made, so nothing is asserted by its absence -- which is what separates 34(d) from 13(c) and 14(c).

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 15
          },
          "kin": {
            "kin:position": {
              "latitude": 50,
              "longitude": -1.4
            },
            "kin:heading_deg": 0,
            "kin:sog_kn": 12,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:yacht"
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          },
          "act": {
            "act:doubt": true
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 40
            },
            "geo": {
              "geo:rel_bearing_deg": 280,
              "geo:bearing_change_deg_min": 0,
              "geo:cpa_m": 1,
              "geo:tcpa_s": 1023,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 40,
            "range_nm": 3,
            "kin": {
              "kin:position": {
                "latitude": 50.0383,
                "longitude": -1.35
              },
              "kin:heading_deg": 300,
              "kin:sog_kn": 7.83,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:cargo"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry                        | modality |
      | rule:4                       |          |
      | rule:11                      |          |
      | rule:7d_i                    |          |
      | rule:8f_iii                  |          |
      | rule:15a:crossing            |          |
      | rule:15a:keep_out_of_the_way |          |
      | rule:34d                     |          |
      | rule:34d:flashes             |          |

  Scenario: 34(d): no doubt stated, so no signal is demanded
    The same crossing with the act absent. Absence fires nothing: a vessel is never told to sound five blasts because a consumer left a field out, which is the rule the whole act class is built on.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 15
          },
          "kin": {
            "kin:position": {
              "latitude": 50,
              "longitude": -1.4
            },
            "kin:heading_deg": 0,
            "kin:sog_kn": 12,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:yacht"
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          },
          "act": {}
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 40
            },
            "geo": {
              "geo:rel_bearing_deg": 280,
              "geo:bearing_change_deg_min": 0,
              "geo:cpa_m": 1,
              "geo:tcpa_s": 1023,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 40,
            "range_nm": 3,
            "kin": {
              "kin:position": {
                "latitude": 50.0383,
                "longitude": -1.35
              },
              "kin:heading_deg": 300,
              "kin:sog_kn": 7.83,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:cargo"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry                        | modality |
      | rule:4                       |          |
      | rule:11                      |          |
      | rule:7d_i                    |          |
      | rule:8f_iii                  |          |
      | rule:15a:crossing            |          |
      | rule:15a:keep_out_of_the_way |          |

  Scenario: others: a third vessel ahead, reduced to facts, changes no entry
    The same crossing with a third vessel dead ahead of self, reduced to `others`: one vessel in the ahead sector, 0.8 nm off, foreclosing a helm action into it. No entry reads `others:*` yet, so the entries are the crossing's own.

    Given the circumstances under "intl":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 15
          },
          "kin": {
            "kin:position": {
              "latitude": 50,
              "longitude": -1.4
            },
            "kin:heading_deg": 0,
            "kin:sog_kn": 12,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:yacht"
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 40
            },
            "geo": {
              "geo:rel_bearing_deg": 280,
              "geo:bearing_change_deg_min": 0,
              "geo:cpa_m": 1,
              "geo:tcpa_s": 1023,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 40,
            "range_nm": 3,
            "kin": {
              "kin:position": {
                "latitude": 50.0383,
                "longitude": -1.35
              },
              "kin:heading_deg": 300,
              "kin:sog_kn": 7.83,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:cargo"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry                        | modality |
      | rule:4                       |          |
      | rule:11                      |          |
      | rule:7d_i                    |          |
      | rule:8f_iii                  |          |
      | rule:15a:crossing            |          |
      | rule:15a:keep_out_of_the_way |          |

  Scenario: 18(d): self power-driven, other constrained by her draught, US Inland
    33 CFR 83.18(d) is [Reserved], so self owes the other vessel no duty not to impede her.

    Given the circumstances under "us/inland":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 40
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:cbd",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 220
            },
            "geo": {}
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry   | modality |
      | rule:11 |          |
      | rule:4  |          |

  Scenario: 34(a) and (b): the give-way vessel alters to starboard, US Inland
    One short blast under 33 CFR 83.34(a) means 'I intend to leave you on my port side', which her helm does not say, so neither the whistle nor the light speaks for the turn.

    Given the circumstances under "us/inland":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 15
          },
          "kin": {
            "kin:position": {
              "latitude": 50,
              "longitude": -1.4
            },
            "kin:heading_deg": 0,
            "kin:sog_kn": 12,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:yacht"
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          },
          "act": {
            "act:alter_course": "alter_course:starboard"
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 40
            },
            "geo": {
              "geo:rel_bearing_deg": 280,
              "geo:bearing_change_deg_min": 0,
              "geo:cpa_m": 1,
              "geo:tcpa_s": 1023,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 40,
            "range_nm": 3,
            "kin": {
              "kin:position": {
                "latitude": 50.0383,
                "longitude": -1.35
              },
              "kin:heading_deg": 300,
              "kin:sog_kn": 7.83,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:cargo"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry                        | modality |
      | rule:4                       |          |
      | rule:11                      |          |
      | rule:7d_i                    |          |
      | rule:8f_iii                  |          |
      | rule:15a:crossing            |          |
      | rule:15a:keep_out_of_the_way |          |

  Scenario: 34(a) and (b): the give-way vessel alters to port, US Inland
    The same crossing with the helm the other way: two short blasts mean 'I intend to leave you on my starboard side' under 33 CFR 83.34(a), not a turn to port.

    Given the circumstances under "us/inland":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 15
          },
          "kin": {
            "kin:position": {
              "latitude": 50,
              "longitude": -1.4
            },
            "kin:heading_deg": 0,
            "kin:sog_kn": 12,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:yacht"
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          },
          "act": {
            "act:alter_course": "alter_course:port"
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 40
            },
            "geo": {
              "geo:rel_bearing_deg": 280,
              "geo:bearing_change_deg_min": 0,
              "geo:cpa_m": 1,
              "geo:tcpa_s": 1023,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 40,
            "range_nm": 3,
            "kin": {
              "kin:position": {
                "latitude": 50.0383,
                "longitude": -1.35
              },
              "kin:heading_deg": 300,
              "kin:sog_kn": 7.83,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:cargo"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry                        | modality |
      | rule:4                       |          |
      | rule:11                      |          |
      | rule:7d_i                    |          |
      | rule:8f_iii                  |          |
      | rule:15a:crossing            |          |
      | rule:15a:keep_out_of_the_way |          |

  Scenario: 34(a) and (b): astern propulsion three miles off, US Inland
    33 CFR 83.34(a) reaches power-driven vessels 'meeting or crossing at a distance within half a mile of each other', and these two are three miles apart.

    Given the circumstances under "us/inland":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 15
          },
          "kin": {
            "kin:position": {
              "latitude": 50,
              "longitude": -1.4
            },
            "kin:heading_deg": 0,
            "kin:sog_kn": 12,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:yacht"
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          },
          "act": {
            "act:astern_propulsion": true
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 40
            },
            "geo": {
              "geo:rel_bearing_deg": 280,
              "geo:bearing_change_deg_min": 0,
              "geo:cpa_m": 1,
              "geo:tcpa_s": 1023,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 40,
            "range_nm": 3,
            "kin": {
              "kin:position": {
                "latitude": 50.0383,
                "longitude": -1.35
              },
              "kin:heading_deg": 300,
              "kin:sog_kn": 7.83,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:cargo"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry                        | modality |
      | rule:4                       |          |
      | rule:11                      |          |
      | rule:7d_i                    |          |
      | rule:8f_iii                  |          |
      | rule:15a:crossing            |          |
      | rule:15a:keep_out_of_the_way |          |

  Scenario: 34(d): self is in doubt, US Inland
    33 CFR 83.34(d) prescribes the same five short and rapid blasts, so the international entries are inherited.

    Given the circumstances under "us/inland":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 15
          },
          "kin": {
            "kin:position": {
              "latitude": 50,
              "longitude": -1.4
            },
            "kin:heading_deg": 0,
            "kin:sog_kn": 12,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:yacht"
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          },
          "act": {
            "act:doubt": true
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 40
            },
            "geo": {
              "geo:rel_bearing_deg": 280,
              "geo:bearing_change_deg_min": 0,
              "geo:cpa_m": 1,
              "geo:tcpa_s": 1023,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 40,
            "range_nm": 3,
            "kin": {
              "kin:position": {
                "latitude": 50.0383,
                "longitude": -1.35
              },
              "kin:heading_deg": 300,
              "kin:sog_kn": 7.83,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:cargo"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ]
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry                        | modality |
      | rule:4                       |          |
      | rule:11                      |          |
      | rule:7d_i                    |          |
      | rule:8f_iii                  |          |
      | rule:15a:crossing            |          |
      | rule:15a:keep_out_of_the_way |          |
      | rule:34d                     |          |
      | rule:34d:flashes             |          |

  Scenario: 34(c)(i): one short blast to overtake on the starboard side in a narrow channel, US Inland
    Self comes up from dead astern in a narrow channel, where the international signal would be two prolonged blasts and one short; 33 CFR 83.34(c)(i)(1) prescribes one short blast.

    Given the circumstances under "us/inland":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 30
          },
          "kin": {
            "kin:heading_deg": 0,
            "kin:sog_kn": 6,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:cargo"
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          },
          "act": {
            "act:overtake_intent": "overtake_intent:starboard"
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 24
            },
            "geo": {
              "geo:rel_bearing_deg": 180,
              "geo:bearing_change_deg_min": 0,
              "geo:cpa_m": 0,
              "geo:tcpa_s": 324,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 0,
            "range_nm": 0.26997840172786175,
            "kin": {
              "kin:heading_deg": 0,
              "kin:sog_kn": 3,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:cargo"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ],
        "conditions": {
          "env:narrow_channel": true,
          "env:traffic_lane": false
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry                             | modality |
      | rule:4                            |          |
      | rule:11                           |          |
      | rule:7d_i                         |          |
      | rule:8f_iii                       |          |
      | rule:13a                          |          |
      | rule:13b                          |          |
      | rule:34c_i:power_driven_starboard |          |

  Scenario: 34(c)(i): two short blasts to overtake on the port side in a narrow channel, US Inland
    The same channel, the other side: 33 CFR 83.34(c)(i)(2).

    Given the circumstances under "us/inland":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 30
          },
          "kin": {
            "kin:heading_deg": 0,
            "kin:sog_kn": 6,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:cargo"
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          },
          "act": {
            "act:overtake_intent": "overtake_intent:port"
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 24
            },
            "geo": {
              "geo:rel_bearing_deg": 180,
              "geo:bearing_change_deg_min": 0,
              "geo:cpa_m": 0,
              "geo:tcpa_s": 324,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 0,
            "range_nm": 0.26997840172786175,
            "kin": {
              "kin:heading_deg": 0,
              "kin:sog_kn": 3,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:cargo"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ],
        "conditions": {
          "env:narrow_channel": true,
          "env:traffic_lane": false
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry                        | modality |
      | rule:4                       |          |
      | rule:11                      |          |
      | rule:7d_i                    |          |
      | rule:8f_iii                  |          |
      | rule:13a                     |          |
      | rule:13b                     |          |
      | rule:34c_i:power_driven_port |          |

  Scenario: 34(c)(i): one short blast to overtake in open water, US Inland
    33 CFR 83.34(c) opens 'When in sight of one another' and names no narrow channel, so the signal is due in open water too, where the international Rules prescribe none.

    Given the circumstances under "us/inland":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 30
          },
          "kin": {
            "kin:heading_deg": 0,
            "kin:sog_kn": 6,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:cargo"
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          },
          "act": {
            "act:overtake_intent": "overtake_intent:starboard"
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 24
            },
            "geo": {
              "geo:rel_bearing_deg": 180,
              "geo:bearing_change_deg_min": 0,
              "geo:cpa_m": 0,
              "geo:tcpa_s": 324,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 0,
            "range_nm": 0.26997840172786175,
            "kin": {
              "kin:heading_deg": 0,
              "kin:sog_kn": 3,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:cargo"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ],
        "conditions": {
          "env:narrow_channel": false,
          "env:traffic_lane": false
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry                             | modality |
      | rule:4                            |          |
      | rule:11                           |          |
      | rule:7d_i                         |          |
      | rule:8f_iii                       |          |
      | rule:13a                          |          |
      | rule:13b                          |          |
      | rule:34c_i:power_driven_starboard |          |

  Scenario: 34(c)(i): a sailing vessel overtaking sounds nothing, US Inland
    33 CFR 83.34(c)(i) is addressed to 'A power-driven vessel intending to overtake another power-driven vessel', and self is under sail.

    Given the circumstances under "us/inland":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:sail",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 30
          },
          "kin": {
            "kin:heading_deg": 0,
            "kin:sog_kn": 6,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:yacht"
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          },
          "act": {
            "act:overtake_intent": "overtake_intent:starboard"
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 24
            },
            "geo": {
              "geo:rel_bearing_deg": 180,
              "geo:bearing_change_deg_min": 0,
              "geo:cpa_m": 0,
              "geo:tcpa_s": 324,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 0,
            "range_nm": 0.26997840172786175,
            "kin": {
              "kin:heading_deg": 0,
              "kin:sog_kn": 3,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:cargo"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ],
        "conditions": {
          "env:narrow_channel": true,
          "env:traffic_lane": false
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry       | modality |
      | rule:4      |          |
      | rule:11     |          |
      | rule:7d_i   |          |
      | rule:8f_iii |          |
      | rule:13a    |          |
      | rule:13b    |          |

  Scenario: 34(c)(i): a sailing vessel being overtaken is sounded nothing, US Inland
    The other gate of the same sentence: self is power-driven and the vessel ahead is under sail.

    Given the circumstances under "us/inland":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 30
          },
          "kin": {
            "kin:heading_deg": 0,
            "kin:sog_kn": 6,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:cargo"
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          },
          "act": {
            "act:overtake_intent": "overtake_intent:port"
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:sail",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 24
            },
            "geo": {
              "geo:rel_bearing_deg": 180,
              "geo:bearing_change_deg_min": 0,
              "geo:cpa_m": 0,
              "geo:tcpa_s": 324,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 0,
            "range_nm": 0.26997840172786175,
            "kin": {
              "kin:heading_deg": 0,
              "kin:sog_kn": 3,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:yacht"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ],
        "conditions": {
          "env:narrow_channel": true,
          "env:traffic_lane": false
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry       | modality |
      | rule:4      |          |
      | rule:11     |          |
      | rule:7d_i   |          |
      | rule:8f_iii |          |
      | rule:13a    |          |
      | rule:13b    |          |
      | rule:18a_iv |          |

  Scenario: 34(c)(ii): the vessel about to be overtaken agrees, US Inland
    Self is the vessel ahead and agrees; 33 CFR 83.34(c)(ii) has her sound 'a similar sound signal' to the one heard, never prolonged, short, prolonged, short.

    Given the circumstances under "us/inland":
      """json
      {
        "self": {
          "fact": {
            "fact:propulsion": "propulsion:power",
            "fact:activity": "activity:none",
            "fact:position": "position:underway",
            "fact:making_way": true,
            "fact:length_m": 24
          },
          "kin": {
            "kin:heading_deg": 0,
            "kin:sog_kn": 3,
            "kin:rot_deg_min": 0,
            "kin:dynamics": "dynamics:cargo"
          },
          "hist": {
            "hist:was_overtaking": false,
            "hist:latched_at_s": null
          },
          "act": {
            "act:overtaking_agreement": true
          }
        },
        "others": [
          {
            "detected": {
              "visual": true
            },
            "fact": {
              "fact:propulsion": "propulsion:power",
              "fact:activity": "activity:none",
              "fact:position": "position:underway",
              "fact:making_way": true,
              "fact:length_m": 30
            },
            "geo": {
              "geo:rel_bearing_deg": 0,
              "geo:bearing_change_deg_min": 0,
              "geo:cpa_m": 0,
              "geo:tcpa_s": 324,
              "geo:risk_of_collision": true
            },
            "bearing_deg": 180,
            "range_nm": 0.26997840172786175,
            "kin": {
              "kin:heading_deg": 0,
              "kin:sog_kn": 6,
              "kin:rot_deg_min": 0,
              "kin:dynamics": "dynamics:cargo"
            },
            "hist": {
              "hist:was_overtaking": false,
              "hist:latched_at_s": null
            }
          }
        ],
        "conditions": {
          "env:narrow_channel": true,
          "env:traffic_lane": false
        }
      }
      """
    When the verb "evaluate" is evaluated
    Then the appraisal against the other is exactly:
      | entry       | modality |
      | rule:4      |          |
      | rule:11     |          |
      | rule:7d_i   |          |
      | rule:8f_iii |          |
      | rule:13b    |          |
