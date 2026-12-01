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