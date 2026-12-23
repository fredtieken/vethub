<script lang="ts">
	import '../app.css';
	import { page } from '$app/state';
	import { goto } from '$app/navigation';
	import { browser } from '$app/environment';
	import { Toaster } from 'svelte-sonner';
	import { Header, Footer } from '$lib/components/layout';
	import { getAccessToken } from '$lib/auth';

	let { children } = $props();

	$effect(() => {
		if (browser && page.url.pathname !== '/login' && !getAccessToken()) {
			goto('/login');
		}
	});
</script>

<Toaster position="top-right" richColors closeButton />

<div class="flex min-h-screen flex-col bg-background">
	<Header />

	<main class="flex-1">
		{@render children()}
	</main>

	<Footer />
</div>
