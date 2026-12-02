import { useEffect, useState } from "react";
import { getWishlistedRecipes, removeWishlistedRecipe, type Recipe } from "../services/api";

function ShoppingListPage({ userId }: { userId: number | null }) {
  return (
    <WishlistSection userId={userId} />
  );
}

function WishlistSection({ userId }: { userId: number | null }) {
  const [recipes, setRecipes] = useState<Recipe[]>([]);

  useEffect(() => {
    if (userId !== null) {
      getWishlistedRecipes(userId).then(setRecipes).catch(console.error);
    }
  }, [userId]);

  if (userId === null) {
    return (
      <div>
        <h1>Wishlist</h1>
        <p>Please login</p>
      </div>
    );
  }

  async function removeRecipe(recipeId: number) {
    if (userId === null) return;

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
          </div>
        ))}
      </div>
    </div>
  );
}

export default ShoppingListPage;
