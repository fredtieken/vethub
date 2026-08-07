<script lang="ts">
	import { page } from '$app/stores';
	import { goto } from '$app/navigation';
	import { getPetById, updatePet } from '$lib/api/pet/PetController';
	import { getPetTypes } from '$lib/api/pet-type/PetTypeController';
	import type { PetResponse, PetTypeResponse } from '$lib/api/models';
	import PetForm from '$lib/components/pets/PetForm.svelte';
	import { Button } from '$lib/components/ui/button';
	import { ArrowLeft, PawPrint } from 'lucide-svelte';
	import { toast } from 'svelte-sonner';

	let pet = $state<PetResponse | null>(null);
	let petTypes = $state<PetTypeResponse[]>([]);
	let loading = $state(true);

	const petId = $derived(Number($page.params.id));

	async function loadData() {
		loading = true;
		try {
			const [fetched, types] = await Promise.all([getPetById(petId), getPetTypes()]);
			pet = fetched;
			petTypes = types;
		} catch (err) {
			toast.error('Failed to load pet');
			console.error('Error:', err);
		} finally {
			loading = false;
		}
	}

	async function handleSubmit(data: {
		name: string;
		birthDate: string;
		typeId: number;
	}) {
		try {
			await updatePet(petId, {
				name: data.name,
				birthDate: data.birthDate,
				typeId: data.typeId
			});
			toast.success('Pet updated successfully');
			goto(`/pets/${petId}`);
		} catch (err) {
			toast.error('Failed to update pet');
			console.error('Error:', err);
		}
	}

	// Load on mount and when id changes
	$effect(() => {
		if (petId) {
			loadData();
		}
	});
</script>

<svelte:head>
	<title>Edit {pet ? pet.name : 'Pet'} | VetHub</title>
</svelte:head>

<div class="container mx-auto max-w-2xl px-4 py-8">
	<!-- Back button -->
	<Button variant="ghost" href="/pets/{petId}" class="mb-6 gap-2">
		<ArrowLeft class="h-4 w-4" />
		Back to Pet
	</Button>

	<div class="mb-6">
		<h1 class="text-2xl font-bold">Edit Pet</h1>
		<p class="text-muted-foreground">Update this patient's information</p>
	</div>

	{#if loading}
		<div class="card p-12 text-center">
			<div class="mx-auto mb-4 h-8 w-8 animate-spin rounded-full border-4 border-primary border-t-transparent"></div>
			<p class="text-muted-foreground">Loading pet...</p>
		</div>
	{:else if !pet}
		<div class="card p-12 text-center">
			<PawPrint class="mx-auto mb-4 h-12 w-12 text-muted-foreground/50" />
			<p class="text-muted-foreground">Pet not found</p>
		</div>
	{:else if petTypes.length === 0}
		<div class="card p-12 text-center">
			<PawPrint class="mx-auto mb-4 h-12 w-12 text-muted-foreground/50" />
			<p class="text-muted-foreground">No pet types available. Please add pet types first.</p>
		</div>
	{:else}
		<div class="card p-6">
			<PetForm
				name={pet.name ?? ''}
				birthDate={pet.birthDate ?? ''}
				typeId={pet.type?.id}
				{petTypes}
				onSubmit={handleSubmit}
				submitLabel="Save Changes"
			/>
		</div>
	{/if}
</div>
