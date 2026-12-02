const API_URL = "http://localhost:8000";

export interface Recipe {
    recipe_id: number;
    name: string;
    description: string | null;
    total_time: string | null;
    servings: number | null;
    cuisine: string | null;
    difficulty: string | null;
    procedure_steps: string | null;
}

export async function getRecipes(): Promise<Recipe[]> {
    const response = await fetch(`${API_URL}/recipes/`);

    if (!response.ok) {
        throw new Error("Failed to fetch recipes");
    }

    return response.json();
}

export async function getRecipeSearch(searchTerm: string): Promise<Recipe[]> {
    const response = await fetch(`${API_URL}/recipes/search/${searchTerm}`);

    if (!response.ok) {
        throw new Error("Failed to fetch recipes");
    }

    return response.json();
}

export async function getRecipeCost(recipeId: number): Promise<[number]> {
    const response = await fetch(`${API_URL}/recipes/${recipeId}/cost`);

    if (!response.ok) {
        throw new Error("Failed to fetch recipe cost");
    }

    return response.json();
}

export async function getRecipeCalories(recipeId: number): Promise<[number]> {
    const response = await fetch(`${API_URL}/recipes/${recipeId}/calories`);

    if (!response.ok) {
        throw new Error("Failed to fetch recipe calories");
    }

    return response.json();
}

export interface Ingredient {
    ingredient_id: number;
    name: string;
    description: string | null;
    price: number | null;
    calories: number | null;
    quantity: number | null;
    units: string | null;
}

export async function getRecipeIngredients(recipeId: number): Promise<Ingredient[]> {
    const response = await fetch(`${API_URL}/recipes/${recipeId}/ingredients/`);

    if (!response.ok) {
        throw new Error("Failed to fetch recipe ingredients");
    }

    return response.json();
}

export interface DietaryRestriction {
    name: string;
}

export interface DietaryRestrictionOption {
    dietary_id: number;
    name: string;
}

export interface CuisineOption {
    cuisine: string;
}

export interface RecipeId {
    recipe_id: number;
}

export async function getRecipesByCuisine(cuisine: string): Promise<RecipeId[]> {
    const response = await fetch(`${API_URL}/recipes/get_recipes_by_cuisine/${cuisine}`);

    if (!response.ok) {
        throw new Error("Failed to fetch recipes by cuisine");
    }

    return response.json();
}

export async function getDietaryRestrictionOptions(): Promise<DietaryRestrictionOption[]> {
    const response = await fetch(`${API_URL}/recipes/dietary_restrictions`);

    if (!response.ok) {
        throw new Error("Failed to fetch dietary restriction options");
    }

    return response.json();
}

export async function getCuisineOptions(): Promise<CuisineOption[]> {
    const response = await fetch(`${API_URL}/recipes/cuisines`);

    if (!response.ok) {
        throw new Error("Failed to fetch cuisine options");
    }

    return response.json();
}

export async function getRecipesWithoutDietaryRestriction(dietaryId: number): Promise<RecipeId[]> {
    const response = await fetch(`${API_URL}/recipes/get_recipes_without_dietary_restriction/${dietaryId}`);

    if (!response.ok) {
        throw new Error("Failed to fetch recipes by dietary restriction");
    }

    return response.json();
}

export async function getRecipeDietaryRestrictions(recipeId: number): Promise<DietaryRestriction[]> {
    const response = await fetch(`${API_URL}/recipes/${recipeId}/dietary_restrictions`);

    if (!response.ok) {
        throw new Error("Failed to fetch recipe dietary restrictions");
    }

    return response.json();
}