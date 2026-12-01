import { useEffect, useState } from "react";
import { getRecipes, type Recipe } from "../services/api";

function RecipesPage() {
  const [recipes, setRecipes] = useState<Recipe[]>([]);

  useEffect(() => {
    getRecipes().then(setRecipes).catch(console.error);
  }, []);

  return (
    <div>
      <h1>Recipe Application</h1>

      {recipes.map((recipe) => (
        <div key={recipe.recipe_id}>
          <h2>{recipe.name}</h2>
          <p>{recipe.description}</p>
          <p>{recipe.cuisine}</p>
          <p>{recipe.difficulty}</p>
        </div>
      ))}
    </div>
  );
}

export default RecipesPage;
