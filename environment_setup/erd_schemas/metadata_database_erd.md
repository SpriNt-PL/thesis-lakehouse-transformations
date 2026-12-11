# Table Descriptions

The PostgreSQL metadata database (`experiment_db`) physically enforces `PRIMARY KEY`, `FOREIGN KEY`, and data type constraints. Only `participant`, `session`, and `participation` are exported to the Data Lakehouse Bronze layer; `station` is strictly operational.

### `participant`
Stores demographic profiles of registered study subjects.

| Column | Data Type | Key / Constraint | Description |
| :--- | :--- | :--- | :--- |
| `participantid` | `INTEGER` | `PK` (auto-increment) | Unique identifier of a registered participant. |
| `name` | `VARCHAR(100)` | `NOT NULL` | Participant full name. |
| `birthday` | `DATE` | `NOT NULL` | Participant date of birth (`YYYY-MM-DD`). |
| `gender` | `VARCHAR(20)` | `NOT NULL` | Gender label (`Male`, `Female`, `Other`). |

### `session`
Stores session-level context and execution timestamps.

| Column | Data Type | Key / Constraint | Description |
| :--- | :--- | :--- | :--- |
| `sessionid` | `INTEGER` | `PK` (auto-increment) | Unique identifier of a laboratory session. |
| `location` | `VARCHAR(100)` | `NOT NULL` | Physical laboratory or venue name. |
| `experiment_type` | `VARCHAR(100)` | `NOT NULL` | Experiment scenario or pairing label (e.g., `Pair_One`). |
| `start_time` | `TIMESTAMP` | `NOT NULL` | Session start timestamp recorded upon clicking *Start Experiment*. |
| `end_time` | `TIMESTAMP` | Nullable | Session termination timestamp recorded upon clicking *Stop Experiment*. |

### `station`
Operational table tracking active subject workstations via a 3-second heartbeat loop.

| Column | Data Type | Key / Constraint | Description |
| :--- | :--- | :--- | :--- |
| `station_code` | `VARCHAR(10)` | `PK` | Unique workstation identifier (e.g., `s1`, `s2`). |
| `active` | `BOOLEAN` | `NOT NULL` | Indicates whether the workstation client is currently active. |
| `last_seen` | `TIMESTAMP` | `NOT NULL` | Timestamp of the most recent heartbeat received from the station. |

### `participation`
Associative bridge table linking one participant, one session, and one station with runtime control state.

| Column | Data Type | Key / Constraint | Description |
| :--- | :--- | :--- | :--- |
| `participationid` | `VARCHAR` | `PK` | Composite trial identifier (`part_<participantid>_sess_<sessionid>_st_<station_code>`). |
| `participantid` | `INTEGER` | `FK` | References `participant(participantid)`. |
| `sessionid` | `INTEGER` | `FK` | References `session(sessionid)`. |
| `station_code` | `VARCHAR` | `FK` | References `station(station_code)`. |
| `status` | `VARCHAR(20)` | `NOT NULL` | Execution state controlling station workers (`RUNNING` or `STOPPED`). |
| `sensor_name` | `VARCHAR(50)` | Nullable | Assigned Shimmer3 GSR+ LSL stream name (e.g., `Shimmer_ABA6`). |

# Relations Descriptions

| Parent Table | Child Table | Cardinality | Join Condition | Enforcement |
| :--- | :--- | :---: | :--- | :--- |
| `participant` | `participation` | 1 : N | `participant.participantid = participation.participantid` | Physical `FOREIGN KEY` |
| `session` | `participation` | 1 : N | `session.sessionid = participation.sessionid` | Physical `FOREIGN KEY` |
| `station` | `participation` | 1 : N | `station.station_code = participation.station_code` | Physical `FOREIGN KEY` |

# RDB Schema

```text
participant ( participantid, name, birthday, gender )
session ( sessionid, location, experiment_type, start_time, end_time )
station ( station_code, active, last_seen )
participation ( participationid, participantid REF participant, sessionid REF session, station_code REF station, status, sensor_name )
```