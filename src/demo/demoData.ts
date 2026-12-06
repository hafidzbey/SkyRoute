import { generateRoute17Waypoints } from '../shared/flightTrack.ts';
import type {
  FlightLog,
  Mission,
  TelemetryPoint,
  UserProfile,
  Vehicle,
} from '../types/mission.ts';

/**
 * Frontend-only visitor demo. These credentials are invented for the demo
 * login shown on the sign-in screen; they are not a real backend account
 * and never reach the API. Demo mode renders the sample data below so
 * visitors can explore the mission console when no backend is connected.
 */
export const DEMO_EMAIL = 'demo@skyroute.local';
export const DEMO_PASSWORD = 'demo1234';
export const DEMO_TOKEN = 'demo-frontend-only';

export const demoUser: UserProfile = {
  id: 0,
  email: DEMO_EMAIL,
  name: 'Demo Visitor',
  role: 'demo',
};

const now = new Date().toISOString();
const waypoints = generateRoute17Waypoints(118.3);
const wp11 = waypoints.find((w) => w.seq === 11) ?? waypoints[10];

export function getDemoData(): {
  vehicles: Vehicle[];
  missions: Mission[];
  telemetryHistory: TelemetryPoint[];
  logs: FlightLog[];
} {
  const vehicles: Vehicle[] = [
    {
      id: 1, code: 'Modelo AX3', model: 'Quadrotor Survey AX3', status: 'Connected',
      batteryPercent: 86, signalPercent: 75, voltage: 14.3, temperatureC: 27.0,
      mahUsed: 2663, mahTotal: 4366, lat: wp11.lat, lng: wp11.lng,
      altitudeAmsl: 446, altitudeAto: 1, altitudeAtd: 1.2, headingDeg: 315,
      bearingDeg: 0, pitchDeg: 0, rollDeg: 0, groundDistanceM: 4.2,
      windSpeedMs: 0.4, groundSpeedMs: 0, airSpeedMs: 0, gnssSpeedMs: 0.15,
      activeWaypointIndex: 11, updatedAt: now,
    },
    {
      id: 2, code: 'AeroSurvey V4', model: 'Fixed-Wing VTOL V4', status: 'Standby',
      batteryPercent: 94, signalPercent: 88, voltage: 22.8, temperatureC: 24.5,
      mahUsed: 840, mahTotal: 5200, lat: waypoints[0].lat, lng: waypoints[0].lng,
      altitudeAmsl: 448, altitudeAto: 0, altitudeAtd: 0.0, headingDeg: 45,
      bearingDeg: 12, pitchDeg: 0, rollDeg: 0, groundDistanceM: 0,
      windSpeedMs: 0.6, groundSpeedMs: 0, airSpeedMs: 0, gnssSpeedMs: 0.05,
      activeWaypointIndex: 1, updatedAt: now,
    },
  ];

  const missions: Mission[] = [
    {
      id: 1, vehicleId: 1, routeCode: 'Route № 17', name: 'Routes № 17 (demo sample)',
      missionType: 'Horizontal mapp.', camera: 'Aeria X', planAbove: 'EgTI',
      resolutionCmPx: 2.5, latOverlapPct: 75, longOverlapPct: 68, areaHa: 9.0,
      areaKm: 0.09, flightAltitudeM: 118.3, photosCount: 138, photoIntervalM: 50,
      imageCoverage: '150x100 m', estFlightTime: '00:11:34', estFlightDistanceM: 9637,
      flightLineSpacingM: 38, waypointsCount: 23, perpendicularLines: false,
      reverseFlight: true, showWaypoints: true, isLocked: false, status: 'Paused',
      riskLevel: 'Low', centerLat: 46.54354, centerLng: 6.51716,
      waypointsJson: waypoints, updatedAt: now,
    },
    {
      id: 2, vehicleId: 2, routeCode: 'Route № 18', name: 'Corridor Survey 18 (demo sample)',
      missionType: 'Linear corridor', camera: 'COD 3D', planAbove: 'AED',
      resolutionCmPx: 3.0, latOverlapPct: 70, longOverlapPct: 65, areaHa: 14.5,
      areaKm: 0.145, flightAltitudeM: 140.0, photosCount: 210, photoIntervalM: 45,
      imageCoverage: '180x120 m', estFlightTime: '00:16:10', estFlightDistanceM: 12450,
      flightLineSpacingM: 44, waypointsCount: 23, perpendicularLines: true,
      reverseFlight: false, showWaypoints: true, isLocked: false, status: 'Paused',
      riskLevel: 'Low', centerLat: 46.54354, centerLng: 6.51716,
      waypointsJson: waypoints, updatedAt: now,
    },
  ];

  const telemetryHistory: TelemetryPoint[] = waypoints.slice(0, 11).map((wp, i) => ({
    id: i + 1, vehicleId: 1, missionId: 1, lat: wp.lat, lng: wp.lng,
    altitudeAmsl: 446, altitudeAto: 118.3, altitudeAtd: 118.3, speedKts: 12,
    groundSpeedMs: 6, airSpeedMs: 6, windSpeedMs: 0.4, gnssSpeedMs: 0.15,
    groundDistanceM: 4.2, headingDeg: 315, bearingDeg: 0, pitchDeg: 0, rollDeg: 0,
    voltage: 14.3, temperatureC: 27.0, mahUsed: 2663, mahTotal: 4366,
    batteryPercent: 86, signalPercent: 75, activeWaypointIndex: wp.seq,
    recordedAt: new Date(Date.now() - (11 - i) * 60_000).toISOString(),
  }));

  const logs: FlightLog[] = [
    {
      id: 1, vehicleId: 1, missionId: 1, eventType: 'MISSION_START',
      message: 'Demo sample: Route № 17 initialized on Modelo AX3 (23 waypoints)',
      metadata: { waypoints: 23, areaHa: 9.0, demo: true }, createdAt: now,
    },
    {
      id: 2, vehicleId: 1, missionId: 1, eventType: 'WAYPOINT_REACHED',
      message: 'Demo sample: Waypoint 11 cleared at 118.3 m/AED',
      metadata: { waypoint: 11, demo: true }, createdAt: now,
    },
    {
      id: 3, vehicleId: 1, missionId: 1, eventType: 'MISSION_PAUSE',
      message: 'Demo sample: Hover hold engaged near Waypoint 11',
      metadata: { demo: true }, createdAt: now,
    },
  ];

  return { vehicles, missions, telemetryHistory, logs };
}
