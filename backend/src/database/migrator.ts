import { readFileSync } from "fs";
import { join, dirname } from "path";
import { fileURLToPath } from "url";
import { pool, query } from "../config/database.js";
import logger from "../config/logger.js";

const __filename = fileURLToPath(import.meta.url);
const __dirname = dirname(__filename);

interface Migration {
  name: string;
  path: string;
}

const migrations: Migration[] = [
  {
    name: "001_initial_schema",
    path: join(__dirname, "migrations", "001_initial_schema.sql"),
  },
  {
    name: "002_entity_tables",
    path: join(__dirname, "migrations", "002_entity_tables.sql"),
  },
  {
    name: "003_admin_tables",
    path: join(__dirname, "migrations", "003_admin_tables.sql"),
  },
  {
    name: "004_license_sync_settings",
    path: join(__dirname, "migrations", "004_license_sync_settings.sql"),
  },
  {
    name: "005_app_versions",
    path: join(__dirname, "migrations", "005_app_versions.sql"),
  },
  {
    name: "006_settings_sync_columns",
    path: join(__dirname, "migrations", "006_settings_sync_columns.sql"),
  },
  {
    name: "007_invoice_items_sync_columns",
    path: join(__dirname, "migrations", "007_invoice_items_sync_columns.sql"),
  },
  {
    name: "008_fix_invoice_items_client_id",
    path: join(__dirname, "migrations", "008_fix_invoice_items_client_id.sql"),
  },
  {
    name: "009_fix_product_units_id_size",
    path: join(__dirname, "migrations", "009_fix_product_units_id_size.sql"),
  },
  {
    name: "010_packages_system",
    path: join(__dirname, "migrations", "010_packages_system.sql"),
  },
  {
    name: "011_license_devices",
    path: join(__dirname, "migrations", "011_license_devices.sql"),
  },
  {
    name: "012_add_units_per_carton",
    path: join(__dirname, "migrations", "012_add_units_per_carton.sql"),
  },
  {
    name: "013_fix_compound_id_sizes",
    path: join(__dirname, "migrations", "013_fix_compound_id_sizes.sql"),
  },
  {
    name: "014_fix_entity_id_sizes",
    path: join(__dirname, "migrations", "014_fix_entity_id_sizes.sql"),
  },
];

export async function runMigrations(): Promise<void> {
  try {
    // Check if migrations table exists
    await query(`
      CREATE TABLE IF NOT EXISTS migrations (
        id INT AUTO_INCREMENT PRIMARY KEY,
        name VARCHAR(255) UNIQUE NOT NULL,
        executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
      ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
    `);

    // Get executed migrations
    const executedMigrations = await query<{ name: string }>(
      "SELECT name FROM migrations"
    );
    const executedNames = new Set(executedMigrations.map((m) => m.name));

    // Run pending migrations
    for (const migration of migrations) {
      if (executedNames.has(migration.name)) {
        logger.info(`⏭️  Migration ${migration.name} already executed`);
        continue;
      }

      logger.info(`🔄 Running migration: ${migration.name}`);

      const connection = await pool.getConnection();
      try {
        await connection.beginTransaction();

        // Read and execute SQL file
        const sql = readFileSync(migration.path, "utf8");
        const statements = sql
          .split(";")
          .map((s) => s.trim())
          .filter((s) => s.length > 0 && !s.startsWith("--"));

        for (const statement of statements) {
          if (statement.toLowerCase().includes("insert into migrations")) {
            continue; // Skip migration record from SQL file
          }
          try {
            await connection.query(statement);
          } catch (stmtError: any) {
            // Tolerate "already exists" type errors — these happen when 
            // schema changes were applied manually before being tracked
            const tolerableErrors = [
              1060, // ER_DUP_FIELDNAME - Duplicate column name
              1061, // ER_DUP_KEYNAME - Duplicate key name
              1062, // ER_DUP_ENTRY - Duplicate entry
              1068, // ER_MULTIPLE_PRI_KEY - Multiple primary key
              1050, // ER_TABLE_EXISTS_ERROR - Table already exists
              1091, // ER_CANT_DROP_FIELD_OR_KEY - Can't DROP; check column/key exists
            ];
            if (tolerableErrors.includes(stmtError.errno)) {
              logger.warn(`⚠️  Skipping (already applied): ${stmtError.sqlMessage}`);
            } else {
              throw stmtError; // Re-throw actual errors
            }
          }
        }

        // Record migration
        await connection.query(
          "INSERT INTO migrations (name) VALUES (?) ON DUPLICATE KEY UPDATE name=name",
          [migration.name]
        );

        await connection.commit();
        logger.info(`✅ Migration ${migration.name} completed`);
      } catch (error) {
        await connection.rollback();
        logger.error({ error }, `❌ Migration ${migration.name} failed`);
        throw error;
      } finally {
        connection.release();
      }
    }

    logger.info("✅ All migrations completed successfully");
  } catch (error) {
    logger.error({ error }, "Migration error");
    throw error;
  }
}

// Run migrations if executed directly
if (import.meta.url === `file://${process.argv[1]}`) {
  runMigrations()
    .then(() => {
      logger.info("Migration process completed");
      process.exit(0);
    })
    .catch((error) => {
      logger.error("Migration process failed:", error);
      process.exit(1);
    });
}
