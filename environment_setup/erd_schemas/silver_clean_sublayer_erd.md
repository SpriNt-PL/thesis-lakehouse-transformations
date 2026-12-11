# Table Descriptions

All Silver Clean tables are persisted as standalone Apache Parquet files in MinIO (`s3://silver-clean/<table_name>/data.parquet`). `PK` and `FK` annotations represent a **logical relational model** enforced procedurally via SQL joins and automated `dbt` schema tests rather than database-level constraints.

### `participant`
| Column | Data Type | Logical Role | Validation / Description |
| :--- | :--- | :--- | :--- |
| `participant_id` | `INTEGER` | Logical PK | Unique, `NOT NULL`. |
| `name` | `VARCHAR` | Attribute | `NOT NULL`, deduplicated. |
| `birthday` | `DATE` | Attribute | `NOT NULL`, cast to `DATE`. |
| `gender` | `VARCHAR` | Attribute | `NOT NULL`, trimmed and uppercased (`MALE`, `FEMALE`, `OTHER`). |

### `session`
| Column | Data Type | Logical Role | Validation / Description |
| :--- | :--- | :--- | :--- |
| `session_id` | `INTEGER` | Logical PK | Unique, `NOT NULL`. |
| `location` | `VARCHAR` | Attribute | `NOT NULL`. |
| `experiment_type` | `VARCHAR` | Attribute | `NOT NULL`. |
| `start_time` | `TIMESTAMP` | Attribute | `NOT NULL`. |
| `end_time` | `TIMESTAMP` | Attribute | `NOT NULL` (excludes aborted or incomplete sessions). |

### `participation`
Transient operational attributes (`station_code`, `status`, `sensor_name`) are pruned at this stage.

| Column | Data Type | Logical Role | Validation / Description |
| :--- | :--- | :--- | :--- |
| `participation_id` | `VARCHAR` | Logical PK | Unique, `NOT NULL`. |
| `participant_id` | `INTEGER` | Logical FK | Logical reference to `participant.participant_id`, `NOT NULL`. |
| `session_id` | `INTEGER` | Logical FK | Logical reference to `session.session_id`, `NOT NULL`. |

### `biosignals`
| Column | Data Type | Logical Role | Validation / Description |
| :--- | :--- | :--- | :--- |
| `participation_id` | `VARCHAR` | Logical FK | Logical reference to `participation.participation_id`, `NOT NULL`. |
| `timestamp` | `TIMESTAMP` | Event Time | Parsed from Unix epoch milliseconds, `NOT NULL`. |
| `gsr` | `FLOAT` | Metric | Galvanic Skin Response skin conductance (uS); `NOT NULL`, `>= 0`. |
| `ppg` | `FLOAT` | Metric | Raw optical Photoplethysmography signal (mV); `NOT NULL`, `>= 0`. |
| `hr` | `FLOAT` | Metric | Derived Heart Rate (BPM); `NOT NULL`, validated within `[0, 250]`. |

### `emotions`
| Column | Data Type | Logical Role | Validation / Description |
| :--- | :--- | :--- | :--- |
| `participation_id` | `VARCHAR` | Logical FK | Logical reference to `participation.participation_id`, `NOT NULL`. |
| `timestamp` | `TIMESTAMP` | Event Time | Parsed from Unix epoch milliseconds, `NOT NULL`. |
| `emotion_happy` | `FLOAT` | Metric | Class probability for Happy (`[0.0, 1.0]`). |
| `emotion_sad` | `FLOAT` | Metric | Class probability for Sad (`[0.0, 1.0]`). |
| `emotion_angry` | `FLOAT` | Metric | Class probability for Angry (`[0.0, 1.0]`). |
| `emotion_surprise` | `FLOAT` | Metric | Class probability for Surprise (`[0.0, 1.0]`). |
| `emotion_disgust` | `FLOAT` | Metric | Class probability for Disgust (`[0.0, 1.0]`). |
| `emotion_neutral` | `FLOAT` | Metric | Class probability for Neutral (`[0.0, 1.0]`). Sum of all 6 probabilities validated within `[0.99, 1.01]`. |
| `dominant` | `VARCHAR` | Attribute | Emotion class label with the highest probability for the frame. |
| `confidence` | `FLOAT` | Metric | Classification confidence score (`[0.0, 1.0]`). |

### `blendshapes`
Raw 478 facial landmark coordinates are omitted here (preserved in Bronze) to minimize columnar storage overhead.

| Column | Data Type | Logical Role | Validation / Description |
| :--- | :--- | :--- | :--- |
| `participation_id` | `VARCHAR` | Logical FK | Logical reference to `participation.participation_id`, `NOT NULL`. |
| `timestamp` | `TIMESTAMP` | Event Time | Parsed from Unix epoch milliseconds, `NOT NULL`. |
| `blendshape_<name>` (52 cols) | `FLOAT` | Metrics | Normalized MediaPipe facial muscle activation scores (`[0.0, 1.0]`). |

**Full list of all 52 `blendshape_<name>` columns (`FLOAT`, `[0.0, 1.0]`):**
`blendshape_neutral`, `blendshape_browDownLeft`, `blendshape_browDownRight`, `blendshape_browInnerUp`, `blendshape_browOuterUpLeft`, `blendshape_browOuterUpRight`, `blendshape_cheekPuff`, `blendshape_cheekSquintLeft`, `blendshape_cheekSquintRight`, `blendshape_eyeBlinkLeft`, `blendshape_eyeBlinkRight`, `blendshape_eyeLookDownLeft`, `blendshape_eyeLookDownRight`, `blendshape_eyeLookInLeft`, `blendshape_eyeLookInRight`, `blendshape_eyeLookOutLeft`, `blendshape_eyeLookOutRight`, `blendshape_eyeLookUpLeft`, `blendshape_eyeLookUpRight`, `blendshape_eyeSquintLeft`, `blendshape_eyeSquintRight`, `blendshape_eyeWideLeft`, `blendshape_eyeWideRight`, `blendshape_jawForward`, `blendshape_jawLeft`, `blendshape_jawOpen`, `blendshape_jawRight`, `blendshape_mouthClose`, `blendshape_mouthDimpleLeft`, `blendshape_mouthDimpleRight`, `blendshape_mouthFrownLeft`, `blendshape_mouthFrownRight`, `blendshape_mouthFunnel`, `blendshape_mouthLeft`, `blendshape_mouthLowerDownLeft`, `blendshape_mouthLowerDownRight`, `blendshape_mouthPressLeft`, `blendshape_mouthPressRight`, `blendshape_mouthPucker`, `blendshape_mouthRight`, `blendshape_mouthRollLower`, `blendshape_mouthRollUpper`, `blendshape_mouthShrugLower`, `blendshape_mouthShrugUpper`, `blendshape_mouthSmileLeft`, `blendshape_mouthSmileRight`, `blendshape_mouthStretchLeft`, `blendshape_mouthStretchRight`, `blendshape_mouthUpperUpLeft`, `blendshape_mouthUpperUpRight`, `blendshape_noseSneerLeft`, `blendshape_noseSneerRight`.

# Relations Descriptions

| Parent Table | Child Table | Cardinality | Logical Join Condition | Enforcement |
| :--- | :--- | :---: | :--- | :--- |
| `participant` | `participation` | 1 : N | `participant.participant_id = participation.participant_id` | Logical FK (`dbt` relationship test) |
| `session` | `participation` | 1 : N | `session.session_id = participation.session_id` | Logical FK (`dbt` relationship test) |
| `participation` | `biosignals` | 1 : N | `participation.participation_id = biosignals.participation_id` | Logical FK (SQL `INNER JOIN` + `dbt` test) |
| `participation` | `emotions` | 1 : N | `participation.participation_id = emotions.participation_id` | Logical FK (SQL `INNER JOIN` + `dbt` test) |
| `participation` | `blendshapes` | 1 : N | `participation.participation_id = blendshapes.participation_id` | Logical FK (SQL `INNER JOIN` + `dbt` test) |

# RDB Schema

```text
participant ( participant_id, name, birthday, gender )
session ( session_id, location, experiment_type, start_time, end_time )
participation ( participation_id, participant_id REF participant, session_id REF session )
biosignals ( participation_id REF participation, timestamp, gsr, ppg, hr )
emotions ( participation_id REF participation, timestamp, emotion_happy, emotion_sad, emotion_angry, emotion_surprise, emotion_disgust, emotion_neutral, dominant, confidence )
blendshapes ( participation_id REF participation, timestamp, blendshape_neutral, blendshape_browDownLeft, blendshape_browDownRight, blendshape_browInnerUp, blendshape_browOuterUpLeft, blendshape_browOuterUpRight, blendshape_cheekPuff, blendshape_cheekSquintLeft, blendshape_cheekSquintRight, blendshape_eyeBlinkLeft, blendshape_eyeBlinkRight, blendshape_eyeLookDownLeft, blendshape_eyeLookDownRight, blendshape_eyeLookInLeft, blendshape_eyeLookInRight, blendshape_eyeLookOutLeft, blendshape_eyeLookOutRight, blendshape_eyeLookUpLeft, blendshape_eyeLookUpRight, blendshape_eyeSquintLeft, blendshape_eyeSquintRight, blendshape_eyeWideLeft, blendshape_eyeWideRight, blendshape_jawForward, blendshape_jawLeft, blendshape_jawOpen, blendshape_jawRight, blendshape_mouthClose, blendshape_mouthDimpleLeft, blendshape_mouthDimpleRight, blendshape_mouthFrownLeft, blendshape_mouthFrownRight, blendshape_mouthFunnel, blendshape_mouthLeft, blendshape_mouthLowerDownLeft, blendshape_mouthLowerDownRight, blendshape_mouthPressLeft, blendshape_mouthPressRight, blendshape_mouthPucker, blendshape_mouthRight, blendshape_mouthRollLower, blendshape_mouthRollUpper, blendshape_mouthShrugLower, blendshape_mouthShrugUpper, blendshape_mouthSmileLeft, blendshape_mouthSmileRight, blendshape_mouthStretchLeft, blendshape_mouthStretchRight, blendshape_mouthUpperUpLeft, blendshape_mouthUpperUpRight, blendshape_noseSneerLeft, blendshape_noseSneerRight )
```