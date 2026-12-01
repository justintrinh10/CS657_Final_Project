import { useEffect, useState } from "react";
import { getRecipes, type Recipe } from "../services/api";

function RecipesPage() {
  const [recipes, setRecipes] = useState<Recipe[]>([]);

  useEffect(() => {
    getRecipes().then(setRecipes).catch(console.error);
  }, []);

  return (
    <div>
      <h1>Recipes</h1>

      <div className="recipes-list">
        {recipes.map((recipe) => (
          recipe_entry(recipe)
        ))}
      </div>
    </div>
  );
}

function recipe_entry(recipe: Recipe){
  return (
    <div className="card recipe-card" key={recipe.recipe_id}>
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
