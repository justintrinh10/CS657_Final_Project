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
  getCuisineOptions,
  getRecipesByCuisine,
  getRecipesWithoutDietaryRestriction,
  getPossibleRecipesByUserDietaryRestrictions,
  getDietaryRestrictionOptions,
  addWishlistedRecipe,
  type CuisineOption,
  type DietaryRestriction,
  type DietaryRestrictionOption,
  type Ingredient,
  type Recipe,
} from "../services/api";

function RecipesPage({ userId }: { userId: number | null }) {
  const [recipes, setRecipes] = useState<Recipe[]>([]);
  const [cuisines, setCuisines] = useState<CuisineOption[]>([]);
  const [filteredRecipes, setFilteredRecipes] = useState<Recipe[]>([]);
  const [dietaryRestrictionOptions, setDietaryRestrictionOptions] = useState<DietaryRestrictionOption[]>([]);
  const [selectedRecipe, setSelectedRecipe] = useState<Recipe | null>(null);
  const [selectedRecipeIngredients, setSelectedRecipeIngredients] = useState<Ingredient[]>([]);
  const [selectedRecipeDietaryRestrictions, setSelectedRecipeDietaryRestrictions] = useState<DietaryRestriction[]>([]);
  const [search, setSearch] = useState<string>("");
  const [selectedCuisine, setSelectedCuisine] = useState<string>("");
  const [selectedDietaryRestriction, setSelectedDietaryRestriction] = useState<number | null>(null);
  const [recipeCalories, setRecipeCalories] = useState<number | null>(null);
  const [recipeCost, setRecipeCost] = useState<number | null>(null);

  useEffect(() => {
    getRecipes().then(setRecipes).catch(console.error);
    getCuisineOptions().then(setCuisines).catch(console.error);
    getDietaryRestrictionOptions().then(setDietaryRestrictionOptions).catch(console.error);
  }, []);

  useEffect(() => {
    let isCurrent = true;

    async function filterRecipes() {
      let filtered = recipes;

      if (selectedCuisine) {
        const cuisineRecipes = await getRecipesByCuisine(selectedCuisine);
        filtered = filtered.filter((recipe) =>
          cuisineRecipes.some((cuisineRecipe) => cuisineRecipe.recipe_id === recipe.recipe_id),
        );
      }

      if (selectedDietaryRestriction !== null) {
        const restrictionRecipes = await getRecipesWithoutDietaryRestriction(selectedDietaryRestriction);
        filtered = filtered.filter((recipe) =>
          restrictionRecipes.some((restrictionRecipe) => restrictionRecipe.recipe_id === recipe.recipe_id),
        );
      }

      if (isCurrent) setFilteredRecipes(filtered);
    }

    filterRecipes().catch(console.error);

    return () => {
      isCurrent = false;
    };
  }, [recipes, selectedCuisine, selectedDietaryRestriction]);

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

  async function filterByUserDietaryRestrictions() {
    if (userId === null) return;

    getPossibleRecipesByUserDietaryRestrictions(userId)
      .then((compatibleRecipes) => {
        const recipeIds = new Set(compatibleRecipes.map((recipe) => recipe.recipe_id));
        setFilteredRecipes((currentRecipes) =>
          currentRecipes.filter((recipe) => recipeIds.has(recipe.recipe_id)),
        );
      })
      .catch(console.error);
  }

  async function addRecipeToWishlist(recipeId: number) {
    if (userId === null) return;

    await addWishlistedRecipe(userId, recipeId).catch(console.error);
  }

  return (
    <div>
      <h1>Recipes</h1>

      <SearchBar search={search} setSearch={setSearch} onSearch={searchRecipes} />

      <div className="recipe-filters">
        <label>
          Cuisine
          <select value={selectedCuisine} onChange={(event) => setSelectedCuisine(event.target.value)}>
            <option value="">All cuisines</option>
            {cuisines.map(({ cuisine }) => (
              <option key={cuisine} value={cuisine}>{cuisine}</option>
            ))}
          </select>
        </label>
        <label>
          Dietary restriction: Does Not
          <select value={selectedDietaryRestriction ?? ""} onChange={(event) => setSelectedDietaryRestriction(event.target.value ? Number(event.target.value) : null)}>
            <option value="">All restrictions</option>
            {dietaryRestrictionOptions.map((restriction) => (
              <option key={restriction.dietary_id} value={restriction.dietary_id}>{restriction.name}</option>
            ))}
          </select>
        </label>
        {userId !== null && (
          <button type="button" onClick={filterByUserDietaryRestrictions}>
            My dietary restrictions
          </button>
        )}
      </div>

      <div className="recipes-list">
        {filteredRecipes.map((recipe) => (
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
            {userId !== null && (
              <button
                type="button"
                onClick={() => addRecipeToWishlist(selectedRecipe.recipe_id)}
              >
                Add to wishlist
              </button>
            )}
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
