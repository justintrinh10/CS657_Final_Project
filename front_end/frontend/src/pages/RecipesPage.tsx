import { useEffect, useState } from "react";
import Modal from "../components/Modal";
import { getRecipes, type Recipe } from "../services/api";

function RecipesPage() {
  const [recipes, setRecipes] = useState<Recipe[]>([]);
  const [selectedRecipe, setSelectedRecipe] = useState<Recipe | null>(null);

  useEffect(() => {
    getRecipes().then(setRecipes).catch(console.error);
  }, []);

  return (
    <div>
      <h1>Recipes</h1>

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
              <span><b>Procedure Steps:</b> {selectedRecipe.procedure_steps || "Not specified"}</span>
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
