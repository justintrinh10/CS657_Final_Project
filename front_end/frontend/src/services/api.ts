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

export async function getRecipeDietaryRestrictions(recipeId: number): Promise<DietaryRestriction[]> {
    const response = await fetch(`${API_URL}/recipes/${recipeId}/dietary_restrictions`);

    if (!response.ok) {
        throw new Error("Failed to fetch recipe dietary restrictions");
    }

    return response.json();
}