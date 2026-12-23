import createClient from 'openapi-fetch';
import type { paths } from '$lib/types/api';
import { SERVER_BASE_URL } from '$lib/config/constants';
import { getAccessToken, getTokenType, logout } from '$lib/auth';
import { browser } from '$app/environment';

/**
 * Pet Clinic API Client
 * 
 * Uses openapi-fetch for type-safe API calls.
 */
export const client = createClient<paths>({
	baseUrl: SERVER_BASE_URL,
	headers: {
		'Content-Type': 'application/json'
	}
});

client.use({
	async onRequest({ request }): Promise<Request> {
		const token = getAccessToken();
		if (token) {
			request.headers.set('Authorization', `${getTokenType()} ${token}`);
		}
		return request;
	},

	async onResponse({ response }): Promise<Response | undefined> {
		if (!response.ok) {
			console.error(`API Error: ${response.status} ${response.statusText}`);
		}
		if (response.status === 401) {
			logout();
			if (browser && window.location.pathname !== '/login') {
				window.location.assign('/login');
			}
		}
		return response;
	}
});
