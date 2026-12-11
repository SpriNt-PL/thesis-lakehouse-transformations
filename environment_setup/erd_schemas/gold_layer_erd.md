# Table Descriptions

The Gold Layer consists of two independent, fully denormalized One Big Table (OBT) Apache Parquet datasets stored in MinIO (`s3://gold/whole-experiment-gold/data.parquet` and `s3://gold/5-second-gold/data.parquet`) for zero-join OLAP querying in DuckDB and Rill.

### `whole-experiment-gold` (85 columns)

| Column | Data Type | Logical Role | Description |
| :--- | :--- | :--- | :--- |
| `id` | `UUID` | Logical PK | Surrogate UUID uniquely identifying each Gold row. |
| `experiment_date` | `DATE` | Attribute | Calendar date of the experimental session. |
| `start_time` | `TIMESTAMP` | Attribute | Parent session start timestamp. |
| `end_time` | `TIMESTAMP` | Attribute | Parent session termination timestamp. |
| `name` | `VARCHAR` | Attribute | Participant full name. |
| `gender` | `VARCHAR` | Attribute | Normalized participant gender label. |
| `age` | `BIGINT` | Attribute | Participant age (in years) at session time. |
| `session_id` | `INTEGER` | Attribute | Identifier of the experimental session. |
| `location` | `VARCHAR` | Attribute | Laboratory or venue where the session took place. |
| `experiment_type` | `VARCHAR` | Attribute | Experiment scenario or pair identifier (e.g., `Pair_One`). |
| `sum_gsr` | `DOUBLE` | Metric | Cumulative sum of valid GSR readings (uS). |
| `count_gsr` | `DOUBLE` | Metric | Total count of valid GSR samples. |
| `avg_gsr` | `DOUBLE` | Metric | Sample-weighted mean GSR (`sum_gsr / NULLIF(count_gsr, 0)`). |
| `sum_ppg` | `DOUBLE` | Metric | Cumulative sum of valid PPG readings (mV). |
| `count_ppg` | `DOUBLE` | Metric | Total count of valid PPG samples. |
| `avg_ppg` | `DOUBLE` | Metric | Sample-weighted mean PPG (`sum_ppg / NULLIF(count_ppg, 0)`). |
| `sum_hr` | `DOUBLE` | Metric | Cumulative sum of valid Heart Rate readings (BPM). |
| `count_hr` | `DOUBLE` | Metric | Total count of valid Heart Rate samples. |
| `avg_hr` | `DOUBLE` | Metric | Sample-weighted mean Heart Rate (`sum_hr / NULLIF(count_hr, 0)`). |
| `emotion_happy_seconds` | `DOUBLE` | Metric | Active duration (seconds) where `happy` was dominant. |
| `emotion_sad_seconds` | `DOUBLE` | Metric | Active duration (seconds) where `sad` was dominant. |
| `emotion_angry_seconds` | `DOUBLE` | Metric | Active duration (seconds) where `angry` was dominant. |
| `emotion_surprise_seconds` | `DOUBLE` | Metric | Active duration (seconds) where `surprise` was dominant. |
| `emotion_disgust_seconds` | `DOUBLE` | Metric | Active duration (seconds) where `disgust` was dominant. |
| `emotion_neutral_seconds` | `DOUBLE` | Metric | Active duration (seconds) where `neutral` was dominant. |
| `emotion_happy_avg` | `DOUBLE` | Metric | Mean predicted probability for `happy`. |
| `emotion_sad_avg` | `DOUBLE` | Metric | Mean predicted probability for `sad`. |
| `emotion_angry_avg` | `DOUBLE` | Metric | Mean predicted probability for `angry`. |
| `emotion_surprise_avg` | `DOUBLE` | Metric | Mean predicted probability for `surprise`. |
| `emotion_disgust_avg` | `DOUBLE` | Metric | Mean predicted probability for `disgust`. |
| `emotion_neutral_avg` | `DOUBLE` | Metric | Mean predicted probability for `neutral`. |
| `emotion_confidence_avg` | `DOUBLE` | Metric | Mean classification confidence score across the session. |
| `emotion_dominant_overall` | `VARCHAR` | Attribute | Most prevalent dominant emotion label across the session. |
| `bs_neutral_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `neutral` exceeded the `0.1` threshold. |
| `bs_brow_down_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `browDownLeft` exceeded the `0.1` threshold. |
| `bs_brow_down_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `browDownRight` exceeded the `0.1` threshold. |
| `bs_brow_inner_up_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `browInnerUp` exceeded the `0.1` threshold. |
| `bs_brow_outer_up_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `browOuterUpLeft` exceeded the `0.1` threshold. |
| `bs_brow_outer_up_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `browOuterUpRight` exceeded the `0.1` threshold. |
| `bs_cheek_puff_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `cheekPuff` exceeded the `0.1` threshold. |
| `bs_cheek_squint_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `cheekSquintLeft` exceeded the `0.1` threshold. |
| `bs_cheek_squint_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `cheekSquintRight` exceeded the `0.1` threshold. |
| `bs_eye_blink_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `eyeBlinkLeft` exceeded the `0.1` threshold. |
| `bs_eye_blink_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `eyeBlinkRight` exceeded the `0.1` threshold. |
| `bs_eye_look_down_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `eyeLookDownLeft` exceeded the `0.1` threshold. |
| `bs_eye_look_down_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `eyeLookDownRight` exceeded the `0.1` threshold. |
| `bs_eye_look_in_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `eyeLookInLeft` exceeded the `0.1` threshold. |
| `bs_eye_look_in_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `eyeLookInRight` exceeded the `0.1` threshold. |
| `bs_eye_look_out_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `eyeLookOutLeft` exceeded the `0.1` threshold. |
| `bs_eye_look_out_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `eyeLookOutRight` exceeded the `0.1` threshold. |
| `bs_eye_look_up_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `eyeLookUpLeft` exceeded the `0.1` threshold. |
| `bs_eye_look_up_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `eyeLookUpRight` exceeded the `0.1` threshold. |
| `bs_eye_squint_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `eyeSquintLeft` exceeded the `0.1` threshold. |
| `bs_eye_squint_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `eyeSquintRight` exceeded the `0.1` threshold. |
| `bs_eye_wide_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `eyeWideLeft` exceeded the `0.1` threshold. |
| `bs_eye_wide_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `eyeWideRight` exceeded the `0.1` threshold. |
| `bs_jaw_forward_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `jawForward` exceeded the `0.1` threshold. |
| `bs_jaw_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `jawLeft` exceeded the `0.1` threshold. |
| `bs_jaw_open_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `jawOpen` exceeded the `0.1` threshold. |
| `bs_jaw_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `jawRight` exceeded the `0.1` threshold. |
| `bs_mouth_close_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthClose` exceeded the `0.1` threshold. |
| `bs_mouth_dimple_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthDimpleLeft` exceeded the `0.1` threshold. |
| `bs_mouth_dimple_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthDimpleRight` exceeded the `0.1` threshold. |
| `bs_mouth_frown_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthFrownLeft` exceeded the `0.1` threshold. |
| `bs_mouth_frown_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthFrownRight` exceeded the `0.1` threshold. |
| `bs_mouth_funnel_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthFunnel` exceeded the `0.1` threshold. |
| `bs_mouth_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthLeft` exceeded the `0.1` threshold. |
| `bs_mouth_lower_down_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthLowerDownLeft` exceeded the `0.1` threshold. |
| `bs_mouth_lower_down_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthLowerDownRight` exceeded the `0.1` threshold. |
| `bs_mouth_press_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthPressLeft` exceeded the `0.1` threshold. |
| `bs_mouth_press_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthPressRight` exceeded the `0.1` threshold. |
| `bs_mouth_pucker_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthPucker` exceeded the `0.1` threshold. |
| `bs_mouth_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthRight` exceeded the `0.1` threshold. |
| `bs_mouth_roll_lower_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthRollLower` exceeded the `0.1` threshold. |
| `bs_mouth_roll_upper_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthRollUpper` exceeded the `0.1` threshold. |
| `bs_mouth_shrug_lower_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthShrugLower` exceeded the `0.1` threshold. |
| `bs_mouth_shrug_upper_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthShrugUpper` exceeded the `0.1` threshold. |
| `bs_mouth_smile_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthSmileLeft` exceeded the `0.1` threshold. |
| `bs_mouth_smile_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthSmileRight` exceeded the `0.1` threshold. |
| `bs_mouth_stretch_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthStretchLeft` exceeded the `0.1` threshold. |
| `bs_mouth_stretch_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthStretchRight` exceeded the `0.1` threshold. |
| `bs_mouth_upper_up_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthUpperUpLeft` exceeded the `0.1` threshold. |
| `bs_mouth_upper_up_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthUpperUpRight` exceeded the `0.1` threshold. |
| `bs_nose_sneer_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `noseSneerLeft` exceeded the `0.1` threshold. |
| `bs_nose_sneer_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `noseSneerRight` exceeded the `0.1` threshold. |

### `5-second-gold` (87 columns)

| Column | Data Type | Logical Role | Description |
| :--- | :--- | :--- | :--- |
| `id` | `UUID` | Logical PK | Surrogate UUID uniquely identifying each Gold row. |
| `window_start` | `TIMESTAMP` | Attribute | Start timestamp of the 5-second aggregation interval. |
| `window_end` | `TIMESTAMP` | Attribute | End timestamp of the 5-second aggregation interval. |
| `experiment_date` | `DATE` | Attribute | Calendar date of the experimental session. |
| `start_time` | `TIMESTAMP` | Attribute | Parent session start timestamp. |
| `end_time` | `TIMESTAMP` | Attribute | Parent session termination timestamp. |
| `name` | `VARCHAR` | Attribute | Participant full name. |
| `gender` | `VARCHAR` | Attribute | Normalized participant gender label. |
| `birthday` | `DATE` | Attribute | Participant date of birth. |
| `session_id` | `INTEGER` | Attribute | Identifier of the experimental session. |
| `location` | `VARCHAR` | Attribute | Laboratory or venue where the session took place. |
| `experiment_type` | `VARCHAR` | Attribute | Experiment scenario or pair identifier (e.g., `Pair_One`). |
| `sum_gsr` | `DOUBLE` | Metric | Cumulative sum of valid GSR readings (uS) in the 5-second window. |
| `count_gsr` | `DOUBLE` | Metric | Total count of valid GSR samples in the 5-second window. |
| `avg_gsr` | `DOUBLE` | Metric | Sample-weighted mean GSR (`sum_gsr / NULLIF(count_gsr, 0)`). |
| `sum_ppg` | `DOUBLE` | Metric | Cumulative sum of valid PPG readings (mV) in the 5-second window. |
| `count_ppg` | `DOUBLE` | Metric | Total count of valid PPG samples in the 5-second window. |
| `avg_ppg` | `DOUBLE` | Metric | Sample-weighted mean PPG (`sum_ppg / NULLIF(count_ppg, 0)`). |
| `sum_hr` | `DOUBLE` | Metric | Cumulative sum of valid Heart Rate readings (BPM) in the 5-second window. |
| `count_hr` | `DOUBLE` | Metric | Total count of valid Heart Rate samples in the 5-second window. |
| `avg_hr` | `DOUBLE` | Metric | Sample-weighted mean Heart Rate (`sum_hr / NULLIF(count_hr, 0)`). |
| `emotion_happy_seconds` | `DOUBLE` | Metric | Active duration (seconds) where `happy` was dominant in the window. |
| `emotion_sad_seconds` | `DOUBLE` | Metric | Active duration (seconds) where `sad` was dominant in the window. |
| `emotion_angry_seconds` | `DOUBLE` | Metric | Active duration (seconds) where `angry` was dominant in the window. |
| `emotion_surprise_seconds` | `DOUBLE` | Metric | Active duration (seconds) where `surprise` was dominant in the window. |
| `emotion_disgust_seconds` | `DOUBLE` | Metric | Active duration (seconds) where `disgust` was dominant in the window. |
| `emotion_neutral_seconds` | `DOUBLE` | Metric | Active duration (seconds) where `neutral` was dominant in the window. |
| `emotion_happy_avg` | `DOUBLE` | Metric | Mean predicted probability for `happy` in the window. |
| `emotion_sad_avg` | `DOUBLE` | Metric | Mean predicted probability for `sad` in the window. |
| `emotion_angry_avg` | `DOUBLE` | Metric | Mean predicted probability for `angry` in the window. |
| `emotion_surprise_avg` | `DOUBLE` | Metric | Mean predicted probability for `surprise` in the window. |
| `emotion_disgust_avg` | `DOUBLE` | Metric | Mean predicted probability for `disgust` in the window. |
| `emotion_neutral_avg` | `DOUBLE` | Metric | Mean predicted probability for `neutral` in the window. |
| `emotion_confidence_avg` | `DOUBLE` | Metric | Mean classification confidence score across the 5-second window. |
| `emotion_dominant_overall` | `VARCHAR` | Attribute | Most prevalent dominant emotion label across the 5-second window. |
| `bs_neutral_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `neutral` exceeded the `0.1` threshold. |
| `bs_brow_down_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `browDownLeft` exceeded the `0.1` threshold. |
| `bs_brow_down_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `browDownRight` exceeded the `0.1` threshold. |
| `bs_brow_inner_up_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `browInnerUp` exceeded the `0.1` threshold. |
| `bs_brow_outer_up_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `browOuterUpLeft` exceeded the `0.1` threshold. |
| `bs_brow_outer_up_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `browOuterUpRight` exceeded the `0.1` threshold. |
| `bs_cheek_puff_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `cheekPuff` exceeded the `0.1` threshold. |
| `bs_cheek_squint_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `cheekSquintLeft` exceeded the `0.1` threshold. |
| `bs_cheek_squint_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `cheekSquintRight` exceeded the `0.1` threshold. |
| `bs_eye_blink_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `eyeBlinkLeft` exceeded the `0.1` threshold. |
| `bs_eye_blink_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `eyeBlinkRight` exceeded the `0.1` threshold. |
| `bs_eye_look_down_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `eyeLookDownLeft` exceeded the `0.1` threshold. |
| `bs_eye_look_down_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `eyeLookDownRight` exceeded the `0.1` threshold. |
| `bs_eye_look_in_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `eyeLookInLeft` exceeded the `0.1` threshold. |
| `bs_eye_look_in_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `eyeLookInRight` exceeded the `0.1` threshold. |
| `bs_eye_look_out_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `eyeLookOutLeft` exceeded the `0.1` threshold. |
| `bs_eye_look_out_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `eyeLookOutRight` exceeded the `0.1` threshold. |
| `bs_eye_look_up_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `eyeLookUpLeft` exceeded the `0.1` threshold. |
| `bs_eye_look_up_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `eyeLookUpRight` exceeded the `0.1` threshold. |
| `bs_eye_squint_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `eyeSquintLeft` exceeded the `0.1` threshold. |
| `bs_eye_squint_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `eyeSquintRight` exceeded the `0.1` threshold. |
| `bs_eye_wide_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `eyeWideLeft` exceeded the `0.1` threshold. |
| `bs_eye_wide_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `eyeWideRight` exceeded the `0.1` threshold. |
| `bs_jaw_forward_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `jawForward` exceeded the `0.1` threshold. |
| `bs_jaw_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `jawLeft` exceeded the `0.1` threshold. |
| `bs_jaw_open_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `jawOpen` exceeded the `0.1` threshold. |
| `bs_jaw_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `jawRight` exceeded the `0.1` threshold. |
| `bs_mouth_close_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthClose` exceeded the `0.1` threshold. |
| `bs_mouth_dimple_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthDimpleLeft` exceeded the `0.1` threshold. |
| `bs_mouth_dimple_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthDimpleRight` exceeded the `0.1` threshold. |
| `bs_mouth_frown_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthFrownLeft` exceeded the `0.1` threshold. |
| `bs_mouth_frown_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthFrownRight` exceeded the `0.1` threshold. |
| `bs_mouth_funnel_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthFunnel` exceeded the `0.1` threshold. |
| `bs_mouth_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthLeft` exceeded the `0.1` threshold. |
| `bs_mouth_lower_down_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthLowerDownLeft` exceeded the `0.1` threshold. |
| `bs_mouth_lower_down_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthLowerDownRight` exceeded the `0.1` threshold. |
| `bs_mouth_press_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthPressLeft` exceeded the `0.1` threshold. |
| `bs_mouth_press_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthPressRight` exceeded the `0.1` threshold. |
| `bs_mouth_pucker_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthPucker` exceeded the `0.1` threshold. |
| `bs_mouth_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthRight` exceeded the `0.1` threshold. |
| `bs_mouth_roll_lower_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthRollLower` exceeded the `0.1` threshold. |
| `bs_mouth_roll_upper_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthRollUpper` exceeded the `0.1` threshold. |
| `bs_mouth_shrug_lower_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthShrugLower` exceeded the `0.1` threshold. |
| `bs_mouth_shrug_upper_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthShrugUpper` exceeded the `0.1` threshold. |
| `bs_mouth_smile_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthSmileLeft` exceeded the `0.1` threshold. |
| `bs_mouth_smile_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthSmileRight` exceeded the `0.1` threshold. |
| `bs_mouth_stretch_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthStretchLeft` exceeded the `0.1` threshold. |
| `bs_mouth_stretch_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthStretchRight` exceeded the `0.1` threshold. |
| `bs_mouth_upper_up_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthUpperUpLeft` exceeded the `0.1` threshold. |
| `bs_mouth_upper_up_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `mouthUpperUpRight` exceeded the `0.1` threshold. |
| `bs_nose_sneer_left_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `noseSneerLeft` exceeded the `0.1` threshold. |
| `bs_nose_sneer_right_seconds` | `DOUBLE` | Metric | Cumulative active duration (seconds) where `noseSneerRight` exceeded the `0.1` threshold. |

# Relations Descriptions

- **No inter-table foreign key relationships exist in the Gold Layer.** 

# RDB Schema

```text
whole-experiment-gold ( id, experiment_date, start_time, end_time, name, gender, age, session_id, location, experiment_type, sum_gsr, count_gsr, avg_gsr, sum_ppg, count_ppg, avg_ppg, sum_hr, count_hr, avg_hr, emotion_happy_seconds, emotion_sad_seconds, emotion_angry_seconds, emotion_surprise_seconds, emotion_disgust_seconds, emotion_neutral_seconds, emotion_happy_avg, emotion_sad_avg, emotion_angry_avg, emotion_surprise_avg, emotion_disgust_avg, emotion_neutral_avg, emotion_confidence_avg, emotion_dominant_overall, bs_neutral_seconds, bs_brow_down_left_seconds, bs_brow_down_right_seconds, bs_brow_inner_up_seconds, bs_brow_outer_up_left_seconds, bs_brow_outer_up_right_seconds, bs_cheek_puff_seconds, bs_cheek_squint_left_seconds, bs_cheek_squint_right_seconds, bs_eye_blink_left_seconds, bs_eye_blink_right_seconds, bs_eye_look_down_left_seconds, bs_eye_look_down_right_seconds, bs_eye_look_in_left_seconds, bs_eye_look_in_right_seconds, bs_eye_look_out_left_seconds, bs_eye_look_out_right_seconds, bs_eye_look_up_left_seconds, bs_eye_look_up_right_seconds, bs_eye_squint_left_seconds, bs_eye_squint_right_seconds, bs_eye_wide_left_seconds, bs_eye_wide_right_seconds, bs_jaw_forward_seconds, bs_jaw_left_seconds, bs_jaw_open_seconds, bs_jaw_right_seconds, bs_mouth_close_seconds, bs_mouth_dimple_left_seconds, bs_mouth_dimple_right_seconds, bs_mouth_frown_left_seconds, bs_mouth_frown_right_seconds, bs_mouth_funnel_seconds, bs_mouth_left_seconds, bs_mouth_lower_down_left_seconds, bs_mouth_lower_down_right_seconds, bs_mouth_press_left_seconds, bs_mouth_press_right_seconds, bs_mouth_pucker_seconds, bs_mouth_right_seconds, bs_mouth_roll_lower_seconds, bs_mouth_roll_upper_seconds, bs_mouth_shrug_lower_seconds, bs_mouth_shrug_upper_seconds, bs_mouth_smile_left_seconds, bs_mouth_smile_right_seconds, bs_mouth_stretch_left_seconds, bs_mouth_stretch_right_seconds, bs_mouth_upper_up_left_seconds, bs_mouth_upper_up_right_seconds, bs_nose_sneer_left_seconds, bs_nose_sneer_right_seconds )

5-second-gold ( id, window_start, window_end, experiment_date, start_time, end_time, name, gender, birthday, session_id, location, experiment_type, sum_gsr, count_gsr, avg_gsr, sum_ppg, count_ppg, avg_ppg, sum_hr, count_hr, avg_hr, emotion_happy_seconds, emotion_sad_seconds, emotion_angry_seconds, emotion_surprise_seconds, emotion_disgust_seconds, emotion_neutral_seconds, emotion_happy_avg, emotion_sad_avg, emotion_angry_avg, emotion_surprise_avg, emotion_disgust_avg, emotion_neutral_avg, emotion_confidence_avg, emotion_dominant_overall, bs_neutral_seconds, bs_brow_down_left_seconds, bs_brow_down_right_seconds, bs_brow_inner_up_seconds, bs_brow_outer_up_left_seconds, bs_brow_outer_up_right_seconds, bs_cheek_puff_seconds, bs_cheek_squint_left_seconds, bs_cheek_squint_right_seconds, bs_eye_blink_left_seconds, bs_eye_blink_right_seconds, bs_eye_look_down_left_seconds, bs_eye_look_down_right_seconds, bs_eye_look_in_left_seconds, bs_eye_look_in_right_seconds, bs_eye_look_out_left_seconds, bs_eye_look_out_right_seconds, bs_eye_look_up_left_seconds, bs_eye_look_up_right_seconds, bs_eye_squint_left_seconds, bs_eye_squint_right_seconds, bs_eye_wide_left_seconds, bs_eye_wide_right_seconds, bs_jaw_forward_seconds, bs_jaw_left_seconds, bs_jaw_open_seconds, bs_jaw_right_seconds, bs_mouth_close_seconds, bs_mouth_dimple_left_seconds, bs_mouth_dimple_right_seconds, bs_mouth_frown_left_seconds, bs_mouth_frown_right_seconds, bs_mouth_funnel_seconds, bs_mouth_left_seconds, bs_mouth_lower_down_left_seconds, bs_mouth_lower_down_right_seconds, bs_mouth_press_left_seconds, bs_mouth_press_right_seconds, bs_mouth_pucker_seconds, bs_mouth_right_seconds, bs_mouth_roll_lower_seconds, bs_mouth_roll_upper_seconds, bs_mouth_shrug_lower_seconds, bs_mouth_shrug_upper_seconds, bs_mouth_smile_left_seconds, bs_mouth_smile_right_seconds, bs_mouth_stretch_left_seconds, bs_mouth_stretch_right_seconds, bs_mouth_upper_up_left_seconds, bs_mouth_upper_up_right_seconds, bs_nose_sneer_left_seconds, bs_nose_sneer_right_seconds )
```