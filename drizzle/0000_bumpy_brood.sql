CREATE TABLE "flight_logs" (
	"id" serial PRIMARY KEY NOT NULL,
	"vehicle_id" integer NOT NULL,
	"mission_id" integer,
	"event_type" text NOT NULL,
	"message" text NOT NULL,
	"metadata" jsonb,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "ingest_api_keys" (
	"id" serial PRIMARY KEY NOT NULL,
	"user_id" integer,
	"name" text NOT NULL,
	"key_prefix" text NOT NULL,
	"key_hash" text NOT NULL,
	"vehicle_code" text,
	"is_active" boolean DEFAULT true NOT NULL,
	"last_used_at" timestamp with time zone,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "ingest_api_keys_key_hash_unique" UNIQUE("key_hash")
);
--> statement-breakpoint
CREATE TABLE "missions" (
	"id" serial PRIMARY KEY NOT NULL,
	"vehicle_id" integer,
	"route_code" text NOT NULL,
	"name" text NOT NULL,
	"mission_type" text DEFAULT 'Horizontal mapp.' NOT NULL,
	"camera" text DEFAULT 'Aeria X' NOT NULL,
	"plan_above" text DEFAULT 'EgTI' NOT NULL,
	"resolution_cm_px" real DEFAULT 2.5 NOT NULL,
	"lat_overlap_pct" integer DEFAULT 75 NOT NULL,
	"long_overlap_pct" integer DEFAULT 68 NOT NULL,
	"area_ha" real DEFAULT 9 NOT NULL,
	"area_km" real DEFAULT 0.09 NOT NULL,
	"flight_altitude_m" real DEFAULT 118.3 NOT NULL,
	"photos_count" integer DEFAULT 138 NOT NULL,
	"photo_interval_m" integer DEFAULT 50 NOT NULL,
	"image_coverage" text DEFAULT '150x100 m' NOT NULL,
	"est_flight_time" text DEFAULT '00:11:34' NOT NULL,
	"est_flight_distance_m" integer DEFAULT 9637 NOT NULL,
	"flight_line_spacing_m" integer DEFAULT 38 NOT NULL,
	"waypoints_count" integer DEFAULT 23 NOT NULL,
	"perpendicular_lines" boolean DEFAULT false NOT NULL,
	"reverse_flight" boolean DEFAULT true NOT NULL,
	"show_waypoints" boolean DEFAULT true NOT NULL,
	"is_locked" boolean DEFAULT false NOT NULL,
	"status" text DEFAULT 'Paused' NOT NULL,
	"risk_level" text DEFAULT 'Low' NOT NULL,
	"center_lat" double precision DEFAULT 46.54354 NOT NULL,
	"center_lng" double precision DEFAULT 6.51716 NOT NULL,
	"waypoints_json" jsonb NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "telemetry_points" (
	"id" serial PRIMARY KEY NOT NULL,
	"vehicle_id" integer NOT NULL,
	"mission_id" integer,
	"lat" double precision NOT NULL,
	"lng" double precision NOT NULL,
	"altitude_amsl" real NOT NULL,
	"altitude_ato" real NOT NULL,
	"altitude_atd" real NOT NULL,
	"speed_kts" real NOT NULL,
	"ground_speed_ms" real NOT NULL,
	"air_speed_ms" real NOT NULL,
	"wind_speed_ms" real NOT NULL,
	"gnss_speed_ms" real NOT NULL,
	"ground_distance_m" real NOT NULL,
	"heading_deg" real NOT NULL,
	"bearing_deg" real NOT NULL,
	"pitch_deg" real DEFAULT 0 NOT NULL,
	"roll_deg" real DEFAULT 0 NOT NULL,
	"voltage" real NOT NULL,
	"temperature_c" real NOT NULL,
	"mah_used" integer NOT NULL,
	"mah_total" integer NOT NULL,
	"battery_percent" integer NOT NULL,
	"signal_percent" integer NOT NULL,
	"active_waypoint_index" integer NOT NULL,
	"recorded_at" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "users" (
	"id" serial PRIMARY KEY NOT NULL,
	"email" text NOT NULL,
	"name" text NOT NULL,
	"password_hash" text NOT NULL,
	"role" text DEFAULT 'operator' NOT NULL,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "users_email_unique" UNIQUE("email")
);
--> statement-breakpoint
CREATE TABLE "vehicles" (
	"id" serial PRIMARY KEY NOT NULL,
	"code" text NOT NULL,
	"model" text NOT NULL,
	"status" text DEFAULT 'Connected' NOT NULL,
	"battery_percent" integer DEFAULT 86 NOT NULL,
	"signal_percent" integer DEFAULT 75 NOT NULL,
	"voltage" real DEFAULT 14.3 NOT NULL,
	"temperature_c" real DEFAULT 27 NOT NULL,
	"mah_used" integer DEFAULT 2663 NOT NULL,
	"mah_total" integer DEFAULT 4366 NOT NULL,
	"lat" double precision DEFAULT 46.54354 NOT NULL,
	"lng" double precision DEFAULT 6.51716 NOT NULL,
	"altitude_amsl" real DEFAULT 446 NOT NULL,
	"altitude_ato" real DEFAULT 1 NOT NULL,
	"altitude_atd" real DEFAULT 1.2 NOT NULL,
	"heading_deg" real DEFAULT 315 NOT NULL,
	"bearing_deg" real DEFAULT 0 NOT NULL,
	"pitch_deg" real DEFAULT 0 NOT NULL,
	"roll_deg" real DEFAULT 0 NOT NULL,
	"ground_distance_m" real DEFAULT 4.2 NOT NULL,
	"wind_speed_ms" real DEFAULT 0.4 NOT NULL,
	"ground_speed_ms" real DEFAULT 0 NOT NULL,
	"air_speed_ms" real DEFAULT 0 NOT NULL,
	"gnss_speed_ms" real DEFAULT 0.15 NOT NULL,
	"active_waypoint_index" integer DEFAULT 11 NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "vehicles_code_unique" UNIQUE("code")
);
--> statement-breakpoint
ALTER TABLE "flight_logs" ADD CONSTRAINT "flight_logs_vehicle_id_vehicles_id_fk" FOREIGN KEY ("vehicle_id") REFERENCES "public"."vehicles"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "flight_logs" ADD CONSTRAINT "flight_logs_mission_id_missions_id_fk" FOREIGN KEY ("mission_id") REFERENCES "public"."missions"("id") ON DELETE set null ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "ingest_api_keys" ADD CONSTRAINT "ingest_api_keys_user_id_users_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."users"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "missions" ADD CONSTRAINT "missions_vehicle_id_vehicles_id_fk" FOREIGN KEY ("vehicle_id") REFERENCES "public"."vehicles"("id") ON DELETE set null ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "telemetry_points" ADD CONSTRAINT "telemetry_points_vehicle_id_vehicles_id_fk" FOREIGN KEY ("vehicle_id") REFERENCES "public"."vehicles"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "telemetry_points" ADD CONSTRAINT "telemetry_points_mission_id_missions_id_fk" FOREIGN KEY ("mission_id") REFERENCES "public"."missions"("id") ON DELETE set null ON UPDATE no action;