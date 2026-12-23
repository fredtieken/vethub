<script lang="ts">
	import { goto } from '$app/navigation';
	import { login } from '$lib/auth';
	import { Button } from '$lib/components/ui/button';
	import { Input } from '$lib/components/ui/input';

	let username = $state('');
	let password = $state('');
	let loading = $state(false);
	let errorMessage = $state('');

	async function handleSubmit(event: SubmitEvent) {
		event.preventDefault();
		errorMessage = '';
		loading = true;

		try {
			await login(username, password);
			await goto('/');
		} catch (error) {
			errorMessage = error instanceof Error ? error.message : 'Unable to sign in';
		} finally {
			loading = false;
		}
	}
</script>

<svelte:head>
	<title>Sign in | VetHub</title>
</svelte:head>

<div class="container mx-auto flex max-w-md justify-center px-4 py-16">
	<form class="card w-full space-y-6 p-8" onsubmit={handleSubmit}>
		<div>
			<h1 class="text-2xl font-semibold text-foreground">Sign in</h1>
			<p class="mt-2 text-sm text-muted-foreground">Use your VetHub account to continue.</p>
		</div>

		{#if errorMessage}
			<p class="text-sm text-destructive" role="alert">{errorMessage}</p>
		{/if}

		<div class="space-y-2">
			<label for="username" class="text-sm font-medium">Username</label>
			<Input id="username" name="username" autocomplete="username" bind:value={username} required />
		</div>

		<div class="space-y-2">
			<label for="password" class="text-sm font-medium">Password</label>
			<Input id="password" name="password" type="password" autocomplete="current-password" bind:value={password} required />
		</div>

		<Button type="submit" class="w-full" disabled={loading}>
			{loading ? 'Signing in...' : 'Sign in'}
		</Button>
	</form>
</div>