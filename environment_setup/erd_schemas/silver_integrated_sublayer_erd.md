# Table Descriptions

All Silver Integrated tables are persisted as Apache Parquet files in MinIO (`s3://silver-integrated/<table_name>/data.parquet`). Telemetry streams are aligned onto a uniform 1-second grid bounded by each session's `[start_time, end_time]`, storing additive sums (`DOUBLE`) alongside `record_count` (`BIGINT`) to enable exact sample-weighted rollups downstream. `PK` and `FK` annotations represent a **logical relational model**.

### `participant`, `session`, `participation`
Carried forward directly from Silver Clean without structural modification:
- **`participant`**: `participant_id` (`INTEGER`, Logical PK), `name` (`VARCHAR`), `birthday` (`DATE`), `gender` (`VARCHAR`).
- **`session`**: `session_id` (`INTEGER`, Logical PK), `location` (`VARCHAR`), `experiment_type` (`VARCHAR`), `start_time` (`TIMESTAMP`), `end_time` (`TIMESTAMP`).
- **`participation`**: `participation_id` (`VARCHAR`, Logical PK), `participant_id` (`INTEGER`, Logical FK), `session_id` (`INTEGER`, Logical FK).

### `biosignals` (1-second aligned)
| Column | Data Type | Logical Role | Description |
| :--- | :--- | :--- | :--- |
| `participation_id` | `VARCHAR` | Logical PK, FK | Logical reference to `participation.participation_id`. |
| `timestamp` | `TIMESTAMP` | Logical PK | 1-second truncated time-grid bucket (`date_trunc('second', ...)`). |
| `gsr_sum` | `DOUBLE` | Additive Sum | Sum of valid GSR readings in the 1-second bucket (`0` if empty). |
| `ppg_sum` | `DOUBLE` | Additive Sum | Sum of valid PPG readings in the 1-second bucket (`0` if empty). |
| `hr_sum` | `DOUBLE` | Additive Sum | Sum of valid HR readings in the 1-second bucket (`0` if empty). |
| `record_count` | `BIGINT` | Denominator | Number of biosignal samples aggregated in the 1-second bucket (`0` if empty). |

### `emotions` (1-second aligned)
| Column | Data Type | Logical Role | Description |
| :--- | :--- | :--- | :--- |
| `participation_id` | `VARCHAR` | Logical PK, FK | Logical reference to `participation.participation_id`. |
| `timestamp` | `TIMESTAMP` | Logical PK | 1-second truncated time-grid bucket. |
| `emotion_happy_sum` | `DOUBLE` | Additive Sum | Sum of Happy probabilities in the 1-second bucket. |
| `emotion_sad_sum` | `DOUBLE` | Additive Sum | Sum of Sad probabilities in the 1-second bucket. |
| `emotion_angry_sum` | `DOUBLE` | Additive Sum | Sum of Angry probabilities in the 1-second bucket. |
| `emotion_surprise_sum` | `DOUBLE` | Additive Sum | Sum of Surprise probabilities in the 1-second bucket. |
| `emotion_disgust_sum` | `DOUBLE` | Additive Sum | Sum of Disgust probabilities in the 1-second bucket. |
| `emotion_neutral_sum` | `DOUBLE` | Additive Sum | Sum of Neutral probabilities in the 1-second bucket. |
| `dominant` | `VARCHAR` | Attribute | Dominant emotion label for the 1-second interval. |
| `confidence_sum` | `DOUBLE` | Additive Sum | Sum of model confidence scores in the 1-second bucket. |
| `record_count` | `BIGINT` | Denominator | Number of emotion frames aggregated in the 1-second bucket. |

### `blendshapes` (1-second aligned)
| Column | Data Type | Logical Role | Description |
| :--- | :--- | :--- | :--- |
| `participation_id` | `VARCHAR` | Logical PK, FK | Logical reference to `participation.participation_id`. |
| `timestamp` | `TIMESTAMP` | Logical PK | 1-second truncated time-grid bucket. |
| `blendshape_<name>` (52 cols) | `DOUBLE` | Aggregated Metric | Per-second aggregated blendshape values / active indicators (`> 0.1` threshold) across all 52 MediaPipe blendshapes. |
| `record_count` | `BIGINT` | Denominator | Number of blendshape frames aggregated in the 1-second bucket. |

# Relations Descriptions

| Parent Table | Child Table | Cardinality | Logical Join Condition | Enforcement |
| :--- | :--- | :---: | :--- | :--- |
| `participant` | `participation` | 1 : N | `participant.participant_id = participation.participant_id` | Logical FK (`dbt` test) |
| `session` | `participation` | 1 : N | `session.session_id = participation.session_id` | Logical FK (`dbt` test) |
| `participation` | `biosignals` | 1 : N | `participation.participation_id = biosignals.participation_id` | Logical FK (`dbt` test) |
| `participation` | `emotions` | 1 : N | `participation.participation_id = emotions.participation_id` | Logical FK (`dbt` test) |
| `participation` | `blendshapes` | 1 : N | `participation.participation_id = blendshapes.participation_id` | Logical FK (`dbt` test) |

*(In the Gold layer, `biosignals`, `emotions`, and `blendshapes` are joined cross-modally on their shared composite logical primary key `(participation_id, timestamp)`.)*

# RDB Schema

```text
participant ( participant_id, name, birthday, gender )
session ( session_id, location, experiment_type, start_time, end_time )
participation ( participation_id, participant_id REF participant, session_id REF session )
biosignals ( participation_id REF participation, timestamp, gsr_sum, ppg_sum, hr_sum, record_count )
emotions ( participation_id REF participation, timestamp, emotion_happy_sum, emotion_sad_sum, emotion_angry_sum, emotion_surprise_sum, emotion_disgust_sum, emotion_neutral_sum, dominant, confidence_sum, record_count )
blendshapes ( participation_id REF participation, timestamp, blendshape_neutral, blendshape_browDownLeft, blendshape_browDownRight, blendshape_browInnerUp, blendshape_browOuterUpLeft, blendshape_browOuterUpRight, blendshape_cheekPuff, blendshape_cheekSquintLeft, blendshape_cheekSquintRight, blendshape_eyeBlinkLeft, blendshape_eyeBlinkRight, blendshape_eyeLookDownLeft, blendshape_eyeLookDownRight, blendshape_eyeLookInLeft, blendshape_eyeLookInRight, blendshape_eyeLookOutLeft, blendshape_eyeLookOutRight, blendshape_eyeLookUpLeft, blendshape_eyeLookUpRight, blendshape_eyeSquintLeft, blendshape_eyeSquintRight, blendshape_eyeWideLeft, blendshape_eyeWideRight, blendshape_jawForward, blendshape_jawLeft, blendshape_jawOpen, blendshape_jawRight, blendshape_mouthClose, blendshape_mouthDimpleLeft, blendshape_mouthDimpleRight, blendshape_mouthFrownLeft, blendshape_mouthFrownRight, blendshape_mouthFunnel, blendshape_mouthLeft, blendshape_mouthLowerDownLeft, blendshape_mouthLowerDownRight, blendshape_mouthPressLeft, blendshape_mouthPressRight, blendshape_mouthPucker, blendshape_mouthRight, blendshape_mouthRollLower, blendshape_mouthRollUpper, blendshape_mouthShrugLower, blendshape_mouthShrugUpper, blendshape_mouthSmileLeft, blendshape_mouthSmileRight, blendshape_mouthStretchLeft, blendshape_mouthStretchRight, blendshape_mouthUpperUpLeft, blendshape_mouthUpperUpRight, blendshape_noseSneerLeft, blendshape_noseSneerRight, record_count )
```