import { useEffect, useState } from "react";
import {
  addPantryIngredient,
  getIngredientOptions,
  getUserPantry,
  getUserShoppingList,
  getWishlistedRecipes,
  removePantryIngredient,
  removeWishlistedRecipe,
  type IngredientOption,
  type PantryEntry,
  type ShoppingListEntry,
  type WishlistRecipe,
} from "../services/api";

function ShoppingListPage({ userId }: { userId: number | null }) {
  if (userId === null) {
    return (
      <div>
        <h1>Shopping List</h1>
        <p>Please login</p>
      </div>
    );
  }

  return (
    <>
      <WishlistSection userId={userId} />
      <PantrySection userId={userId} />
      <ShoppingListSection userId={userId} />
    </>
  );
}

function WishlistSection({ userId }: { userId: number }) {
  const [recipes, setRecipes] = useState<WishlistRecipe[]>([]);

  useEffect(() => {
    getWishlistedRecipes(userId).then(setRecipes).catch(console.error);
  }, [userId]);

  async function removeRecipe(recipeId: number) {
    try {
      await removeWishlistedRecipe(userId, recipeId);
      setRecipes(await getWishlistedRecipes(userId));
    } catch (error) {
      console.error("Failed to remove wishlisted recipe", error);
    }
  }

  return (
    <div>
      <h1>Wishlist</h1>
      <div className="recipes-list">
        {recipes.length === 0 && <p>No wishlisted recipes yet.</p>}
        {recipes.map((recipe) => (
          <div className="card recipe-card" key={recipe.recipe_id}>
            <div className="wishlist-recipe-heading">
              <h2>{recipe.name}</h2>
              <button type="button" onClick={() => removeRecipe(recipe.recipe_id)}>x</button>
            </div>
            <p>{recipe.description}</p>
            <div className="recipe-info">
              <span>Cuisine: {recipe.cuisine || "Not specified"}</span>
              <span>Difficulty: {recipe.difficulty || "Not specified"}</span>
            </div>
            <div>
              <span>Quantity in Wishlist: {recipe.quantity}</span>
            </div>
          </div>
        ))}
      </div>
    </div>
  );
}

function PantrySection({ userId }: { userId: number }) {
  const [ingredients, setIngredients] = useState<PantryEntry[]>([]);
  const [ingredientOptions, setIngredientOptions] = useState<IngredientOption[]>([]);
  const [selectedIngredient, setSelectedIngredient] = useState("");
  const [quantity, setQuantity] = useState("1");

  useEffect(() => {
    getIngredientOptions().then(setIngredientOptions).catch(console.error);
    getUserPantry(userId).then(setIngredients).catch(console.error);
  }, [userId]);

  async function addIngredient() {
    const ingredientId = Number(selectedIngredient);
    const amount = Number(quantity);
    if (!ingredientId || amount <= 0) return;

    try {
      await addPantryIngredient(userId, ingredientId, amount);
      setIngredients(await getUserPantry(userId));
      setSelectedIngredient("");
      setQuantity("1");
    } catch (error) {
      console.error("Failed to add ingredient to pantry", error);
    }
  }

  async function removeIngredient(ingredientId: number) {
    try {
      await removePantryIngredient(userId, ingredientId);
      setIngredients(await getUserPantry(userId));
    } catch (error) {
      console.error("Failed to remove ingredient from pantry", error);
    }
  }

  return (
    <div>
      <h1>Pantry</h1>
      <div className="pantry-add-controls">
        <select
          value={selectedIngredient}
          onChange={(event) => setSelectedIngredient(event.target.value)}
        >
          <option value="">Choose an ingredient</option>
          {ingredientOptions.map((ingredient) => (
            <option key={ingredient.ingredient_id} value={ingredient.ingredient_id}>
              {ingredient.name}
            </option>
          ))}
        </select>
        <input
          type="number"
          min="0.01"
          step="1"
          value={quantity}
          onChange={(event) => setQuantity(event.target.value)}
        />
        <button
          type="button"
          disabled={!selectedIngredient || Number(quantity) <= 0}
          onClick={addIngredient}
        >
          Add
        </button>
      </div>
      <div className="recipes-list">
        {ingredients.length === 0 && <p>No pantry ingredients yet.</p>}
        {ingredients.map((ingredient) => (
          <div className="card recipe-card" key={ingredient.ingredient_id}>
            <div className="wishlist-recipe-heading">
              <h2>{ingredient.name}</h2>
              <button type="button" onClick={() => removeIngredient(ingredient.ingredient_id)}>x</button>
            </div>
            <p>
              Quantity: {ingredient.quantity}
              {ingredient.units ? ` ${ingredient.units}` : ""}
            </p>
          </div>
        ))}
      </div>
    </div>
  );
}

function ShoppingListSection({ userId }: { userId: number }) {
  const [shoppingList, setShoppingList] = useState<ShoppingListEntry[]>([]);
  const totalCost = shoppingList.reduce((total, ingredient) => total + (ingredient.cost ?? 0), 0);
  const hasAllCosts = shoppingList.every((ingredient) => ingredient.cost !== null);

  useEffect(() => {
    getUserShoppingList(userId).then(setShoppingList).catch(console.error);
  }, [userId]);

  return (
    <div>
      <h1>Shopping List</h1>
      <button type="button" onClick={() => getUserShoppingList(userId).then(setShoppingList).catch(console.error)}>
        Refresh
      </button>
      <p>Ingredients needed for your wishlist:</p>
      <div className="recipes-list">
        {shoppingList.length === 0 && <p>No ingredients needed for your wishlist.</p>}
        {shoppingList.map((ingredient) => (
          <div className="card recipe-card" key={ingredient.ingredient_id}>
            <h2>{ingredient.name}</h2>
            <p>Quantity: {ingredient.quantity}</p>
            <p>
              Cost: {ingredient.cost === null ? "Not available" : `$${ingredient.cost.toFixed(2)}`}
            </p>
          </div>
        ))}
      </div>
      <p className="shopping-list-total">
        Total cost: {hasAllCosts ? `$${totalCost.toFixed(2)}` : "Not available"}
      </p>
    </div>
  );
}

export default ShoppingListPage;
