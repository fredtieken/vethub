import { browser } from '$app/environment';
import { AUTH_LOGIN_URL } from '$lib/config/constants';

const ACCESS_TOKEN_KEY = 'vethub.access-token';
const TOKEN_TYPE_KEY = 'vethub.token-type';
const TOKEN_EXPIRY_KEY = 'vethub.token-expiry';

type LoginResponse = {
	token?: string;
	tokenType?: string;
	expiresIn?: number;
};

export function getAccessToken(): string | null {
	if (!browser) return null;

	const token = sessionStorage.getItem(ACCESS_TOKEN_KEY);
	const expiry = Number(sessionStorage.getItem(TOKEN_EXPIRY_KEY));
	if (!token || (expiry > 0 && Date.now() >= expiry)) {
		logout();
		return null;
	}

	return token;
}

export function getTokenType(): string {
	return browser ? sessionStorage.getItem(TOKEN_TYPE_KEY) || 'Bearer' : 'Bearer';
}

export async function login(username: string, password: string): Promise<void> {
	const response = await fetch(AUTH_LOGIN_URL, {
		method: 'POST',
		headers: { 'Content-Type': 'application/json' },
		body: JSON.stringify({ username, password })
	});

	if (!response.ok) {
		throw new Error('Invalid username or password');
	}

	const payload = (await response.json()) as LoginResponse;
	const token = payload.token;
	if (!token) {
		throw new Error('The login response did not contain a JWT');
	}

	if (browser) {
		sessionStorage.setItem(ACCESS_TOKEN_KEY, token);
		sessionStorage.setItem(TOKEN_TYPE_KEY, payload.tokenType || 'Bearer');
		if (payload.expiresIn) {
			sessionStorage.setItem(TOKEN_EXPIRY_KEY, String(Date.now() + payload.expiresIn * 1000));
		} else {
			sessionStorage.removeItem(TOKEN_EXPIRY_KEY);
		}
	}
}

export function logout(): void {
	if (browser) {
		sessionStorage.removeItem(ACCESS_TOKEN_KEY);
		sessionStorage.removeItem(TOKEN_TYPE_KEY);
		sessionStorage.removeItem(TOKEN_EXPIRY_KEY);
	}
}