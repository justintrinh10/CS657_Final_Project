import { useEffect, useState } from "react";
import Modal from "../components/Modal";
import SearchBar from "../components/SearchBar";
import {
  getRecipeCalories,
  getRecipeCost,
  getRecipeDietaryRestrictions,
  getRecipeIngredients,
  getRecipeSearch,
  getRecipes,
  type DietaryRestriction,
  type Ingredient,
  type Recipe,
} from "../services/api";

function RecipesPage() {
  const [recipes, setRecipes] = useState<Recipe[]>([]);
  const [selectedRecipe, setSelectedRecipe] = useState<Recipe | null>(null);
  const [selectedRecipeIngredients, setSelectedRecipeIngredients] = useState<Ingredient[]>([]);
  const [selectedRecipeDietaryRestrictions, setSelectedRecipeDietaryRestrictions] = useState<DietaryRestriction[]>([]);
  const [search, setSearch] = useState<string>("");
  const [recipeCalories, setRecipeCalories] = useState<number | null>(null);
  const [recipeCost, setRecipeCost] = useState<number | null>(null);

  useEffect(() => {
    getRecipes().then(setRecipes).catch(console.error);
  }, []);

  useEffect(() => {
    if (selectedRecipe) {
      setSelectedRecipeDietaryRestrictions([]);
      setSelectedRecipeIngredients([]);
      setRecipeCalories(null);
      setRecipeCost(null);
      getRecipeIngredients(selectedRecipe.recipe_id).then(setSelectedRecipeIngredients).catch(console.error);
      getRecipeDietaryRestrictions(selectedRecipe.recipe_id).then(setSelectedRecipeDietaryRestrictions).catch(console.error);
      getRecipeCalories(selectedRecipe.recipe_id).then((calories) => setRecipeCalories(calories[0])).catch(console.error);
      getRecipeCost(selectedRecipe.recipe_id).then((cost) => setRecipeCost(cost[0])).catch(console.error);
    } else {
      setSelectedRecipeIngredients([]);
      setSelectedRecipeDietaryRestrictions([]);
      setRecipeCalories(null);
      setRecipeCost(null);
    }
  }, [selectedRecipe]);

  function searchRecipes() {
    const searchTerm = search.trim();
    const request = searchTerm ? getRecipeSearch(searchTerm) : getRecipes();
    request.then(setRecipes).catch(console.error);
  }

  return (
    <div>
      <h1>Recipes</h1>

      <SearchBar search={search} setSearch={setSearch} onSearch={searchRecipes} />

      <div className="recipes-list">
        {recipes.map((recipe) => (
          recipe_entry(recipe, () => setSelectedRecipe(recipe))
        ))}
      </div>

      <Modal
        isOpen={selectedRecipe !== null}
        title={selectedRecipe?.name ?? ""}
        onClose={() => setSelectedRecipe(null)}
      >
        {selectedRecipe && (
          <>
            <p>{selectedRecipe.description || "No description available."}</p>
            <div className="recipe-modal-info">
              <span>Cuisine: {selectedRecipe.cuisine || "Not specified"}</span>
              <span>Difficulty: {selectedRecipe.difficulty || "Not specified"}</span>
              <span>Total time: {selectedRecipe.total_time || "Not specified"}</span>
              <span>Servings: {selectedRecipe.servings ?? "Not specified"}</span>
              <span>Calories: {recipeCalories !== null ? recipeCalories : "Not specified"}</span>
              <span>Cost: {recipeCost !== null ? `$${recipeCost.toFixed(2)}` : "Not specified"}</span>
              <span><b>Procedure Steps:</b> {selectedRecipe.procedure_steps || "Not specified"}</span>
              <span><b>Ingredients:</b></span>
              <ul>
                {selectedRecipeIngredients.map((ingredient) => (
                  <li key={ingredient.ingredient_id}>
                    {ingredient.name}: {ingredient.quantity} {ingredient.units}
                  </li>
                ))}
              </ul>
              <span><b>Dietary Restrictions:</b></span>
              <ul>
                {selectedRecipeDietaryRestrictions.length > 0
                  ? selectedRecipeDietaryRestrictions.map((restriction) => (
                    <li key={restriction.name}>{restriction.name}</li>
                  ))
                  : <li>Not specified</li>}
              </ul>
            </div>
          </>
        )}
      </Modal>
    </div>
  );
}

function recipe_entry(recipe: Recipe, onSelect: () => void) {
  return (
    <div
      className="card recipe-card"
      key={recipe.recipe_id}
      onClick={onSelect}
    >
      <h2>{recipe.name}</h2>
      <p>{recipe.description}</p>
      <div className="recipe-info">
        <span>Cuisine: {recipe.cuisine}</span>
        <span>Difficulty: {recipe.difficulty}</span>
      </div>
    </div>
  );
}

export default RecipesPage;
