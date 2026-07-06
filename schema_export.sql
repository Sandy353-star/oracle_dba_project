
# Schema Export

## Purpose

Exports one or more schemas from an Oracle database. This is commonly used for database migrations, backups, cloning environments, and refreshing test databases.

---

## Syntax

```bash
expdp system/password@ORCL SCHEMAS=HR DIRECTORY=DATA_PUMP_DIR DUMPFILE=hr_schema.dmp LOGFILE=hr_schema_export.log
```

---

## Example 1: Export a Single Schema

```bash
expdp system/Oracle123@PROD SCHEMAS=HR DIRECTORY=DATA_PUMP_DIR DUMPFILE=hr_schema.dmp LOGFILE=hr_schema_export.log
```

---

## Example 2: Export Multiple Schemas

```bash
expdp system/Oracle123@PROD SCHEMAS=HR,SCOTT,FINANCE DIRECTORY=DATA_PUMP_DIR DUMPFILE=schemas_%U.dmp LOGFILE=multi_schema_export.log
```

---

## Parameters

| Parameter | Description |
|----------|-------------|
| SCHEMAS | Specifies one or more schemas to export |
| DIRECTORY | Oracle directory object |
| DUMPFILE | Dump file name |
| LOGFILE | Export log file |

---

## Sample Output

```
Export: Release 19.0.0.0.0

Starting "SYSTEM"."SYS_EXPORT_SCHEMA_01":

Processing object type SCHEMA_EXPORT/TABLE/TABLE_DATA

Master table "SYSTEM"."SYS_EXPORT_SCHEMA_01" successfully loaded/unloaded

Job "SYSTEM"."SYS_EXPORT_SCHEMA_01" successfully completed.
```

---

## Notes

- Requires DATAPUMP_EXP_FULL_DATABASE or appropriate privileges.
- The schema owner can export their own schema.
- Verify free disk space before starting the export.
- Review the log file for any warnings or errors after completion.

---

## Production Use Cases

- Backup a single application schema.
- Refresh a TEST or UAT environment.
- Migrate an application schema to another server.
- Clone a schema before an application upgrade.
