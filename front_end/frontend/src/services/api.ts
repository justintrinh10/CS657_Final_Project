const API_URL = "http://localhost:8000";

export async function loginUser(username: string, password: string): Promise<number> {
    const userResponse = await fetch(`${API_URL}/users/get_user_id_by_username/${username}`,);

    if (!userResponse.ok) {
        throw new Error("Invalid username or password");
    }

    const { user_id: userId }: { user_id: number } = await userResponse.json();
    const passwordResponse = await fetch(`${API_URL}/users/password_match`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ user_id: userId, password }),
    });

    if (!passwordResponse.ok) {
        throw new Error("Invalid username or password");
    }

    return userId;
}

export async function createUser(user: {
    name: string;
    email: string;
    username: string;
    password: string;
}): Promise<number> {
    const response = await fetch(`${API_URL}/users/create_user`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(user),
    });

    if (!response.ok) {
        throw new Error(
            response.status === 404
                ? "That username or email is already in use"
                : "Could not create account",
        );
    }

    const { user_id }: { user_id: number } = await response.json();
    return user_id;
}

export interface User {
    user_id: number;
    name: string;
    email: string;
    username: string;
    created_at: string;
}

export async function getUserById(userId: number): Promise<User> {
    const response = await fetch(`${API_URL}/users/${userId}`);

    if (!response.ok) {
        throw new Error("Failed to fetch user");
    }

    return response.json();
}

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

export interface WishlistRecipe extends Recipe {
    quantity: number;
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

export interface IngredientOption {
    ingredient_id: number;
    name: string;
}

export interface PantryEntry {
    ingredient_id: number;
    name: string;
    quantity: number;
    units: string | null;
}

export interface ShoppingListEntry {
    ingredient_id: number;
    name: string;
    quantity: number;
    cost: number | null;
}

export async function getIngredientOptions(): Promise<IngredientOption[]> {
    const response = await fetch(`${API_URL}/recipes/ingredients`);

    if (!response.ok) {
        throw new Error("Failed to fetch ingredients");
    }

    return response.json();
}

export async function getUserPantry(userId: number): Promise<PantryEntry[]> {
    const response = await fetch(`${API_URL}/users/${userId}/pantry`);

    if (!response.ok) {
        throw new Error("Failed to fetch pantry");
    }

    return response.json();
}

export async function getUserShoppingList(userId: number): Promise<ShoppingListEntry[]> {
    const response = await fetch(`${API_URL}/users/${userId}/shopping_list`);

    if (!response.ok) {
        throw new Error("Failed to fetch shopping list");
    }

    return response.json();
}

export async function addPantryIngredient(
    userId: number,
    ingredientId: number,
    quantity: number,
): Promise<void> {
    const response = await fetch(`${API_URL}/users/${userId}/pantry`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ ingredient_id: ingredientId, quantity }),
    });

    if (!response.ok) {
        throw new Error("Failed to add ingredient to pantry");
    }
}

export async function removePantryIngredient(userId: number, ingredientId: number): Promise<void> {
    const response = await fetch(`${API_URL}/users/${userId}/pantry/${ingredientId}`, {
        method: "DELETE",
    });

    if (!response.ok) {
        throw new Error("Failed to remove ingredient from pantry");
    }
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

export async function getUserDietaryRestrictions(userId: number): Promise<DietaryRestrictionOption[]> {
    const response = await fetch(`${API_URL}/users/get_dietary_restrictions/${userId}`);

    if (!response.ok) {
        throw new Error("Failed to fetch user dietary restrictions");
    }

    return response.json();
}

export async function addUserDietaryRestriction(userId: number, restriction: string): Promise<void> {
    const response = await fetch(`${API_URL}/users/add_dietary_restriction/${userId}/${restriction}`, {
        method: "POST",
    });

    if (!response.ok) {
        throw new Error(response.status === 409
            ? "That dietary restriction is already added"
            : "Failed to add dietary restriction");
    }
}

export async function removeUserDietaryRestriction(userId: number, dietaryId: number): Promise<void> {
    const response = await fetch(`${API_URL}/users/remove_dietary_restriction/${userId}/${dietaryId}`, {
        method: "DELETE",
    });

    if (!response.ok) {
        throw new Error("Failed to remove dietary restriction");
    }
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

export async function getPossibleRecipesByUserDietaryRestrictions(userId: number): Promise<RecipeId[]> {
    const response = await fetch(`${API_URL}/users/${userId}/possible_recipes_dietary_restrictions`);

    if (!response.ok) {
        throw new Error("Failed to fetch recipes for user dietary restrictions");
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

export async function getWishlistedRecipes(userId: number): Promise<WishlistRecipe[]> {
    const response = await fetch(`${API_URL}/users/${userId}/wishlist`);

    if (!response.ok) {
        throw new Error("Failed to fetch wishlisted recipes");
    }

    return response.json();
}

export async function addWishlistedRecipe(userId: number, recipeId: number): Promise<{ recipe_id: number; quantity: number }> {
    const response = await fetch(`${API_URL}/users/${userId}/wishlist/${recipeId}`, {
        method: "POST",
    });

    if (!response.ok) {
        throw new Error("Failed to add recipe to wishlist");
    }

    return response.json();
}

export async function removeWishlistedRecipe(userId: number, recipeId: number): Promise<void> {
    const response = await fetch(`${API_URL}/users/${userId}/wishlist/${recipeId}`, {
        method: "DELETE",
    });

    if (!response.ok) {
        throw new Error("Failed to remove recipe from wishlist");
    }
}