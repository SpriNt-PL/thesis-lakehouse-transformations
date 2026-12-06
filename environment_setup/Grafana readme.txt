# Real-Time Monitoring Setup (QuestDB + Grafana)

This guide covers configuring QuestDB, connecting it to Grafana via the PostgreSQL wire protocol, importing the pre-built dashboard, and adding custom live panels.

## 1. Configure QuestDB

1. Log into the QuestDB web interface.
2. Change the instance name to `HotPathTSDB`.

## 2. Connect QuestDB as a Grafana Data Source

1. Open the Grafana web interface (available at `http://localhost:3001` in this setup).
2. In the left sidebar, navigate to **Connections → Add new connection**.
3. Search for and select **PostgreSQL**, then click **Add new data source**.
   *(To edit this configuration later, go to **Connections → Data sources** and select `QuestDB-datasource`.)*
4. Fill in the connection settings:

| Field | Value |
| :--- | :--- |
| **Name** | `QuestDB-datasource` |
| **Host URL** | `localhost:8812` |
| **Database name** | `HotPathTSDB` |
| **Username** | `admin` |
| **Password** | `quest` |
| **TLS/SSL Mode** | `Disable` |

5. Click **Save & test** and verify that the connection test succeeds.

## 3. Import the Pre-Built Dashboard

1. In the left sidebar, go to **Dashboards**, click **New**, and select **Import**.
2. Upload the exported dashboard file (`dashboard-1796259858663.json` — the numeric suffix may vary between exports).
3. Select `QuestDB-datasource` when prompted, then click **Import**.

## 4. Add a Custom Panel

1. Open your dashboard and enter **Edit** mode.
2. Click **Add → Visualization** to create a new panel.
3. In the query editor, switch from **Builder** to **Code**.
4. Enter your SQL query, for example:

```sql
SELECT
  gsr,
  timestamp AS time
FROM biosignals
```

> **Important:** Aliasing `timestamp AS time` is required for Grafana to detect the time axis and render live time-series graphs properly.