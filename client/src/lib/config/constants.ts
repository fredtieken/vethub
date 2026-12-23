/**
 * API Configuration
 * 
 * The API is same-origin in production and proxied to localhost:5173 in development.
 */
const baseUrl =
	import.meta.env.VITE_SERVER_BASE_URL ?? (import.meta.env.DEV ? 'http://localhost:5173' : '');
export const SERVER_BASE_URL: string = `${baseUrl}/api`;

/**
 * Authentication endpoint.
 */
export const AUTH_LOGIN_URL =
	import.meta.env.VITE_AUTH_LOGIN_URL || `${baseUrl}/api/v1/auth/login`;

/**
 * Application metadata
 */
export const APP_NAME = 'Pet Clinic';
export const APP_VERSION = __APP_VERSION__ || '0.1.0';

/**
 * Declare the global __APP_VERSION__ that's injected by Vite
 */
declare const __APP_VERSION__: string;
