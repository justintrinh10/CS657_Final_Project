import { useEffect, useState } from "react";
import { getRecipes, type Recipe } from "./services/api";

function App() {
  const [recipes, setRecipes] = useState<Recipe[]>([]);

  useEffect(() => {
    getRecipes().then(setRecipes).catch(console.error);
  }, []);

  return (
    <div>
      <h1>Recipe Application</h1>

      {recipes.map(recipe => (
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

function login_page() {
  const [username, setUsername] = useState("");
  const [password, setPassword] = useState("");
  const [name, setName] = useState("");
  const [email, setEmail] = useState("");

  const [user_id, setUserId] = useState<number | null>(null);
  let current_username = "";

  return (
    <div>
      <div>
        {user_id ? (
          <h1>Welcome, {current_username}</h1>
        ) : (
          <h1>Please log in</h1>
        )}
      </div>

      <div>
        <h1>Create Account</h1>
        <form>
          <input type="text" placeholder="Username" value={username} onChange={(e) => setUsername(e.target.value)} />
          <input type="password" placeholder="Password" value={password} onChange={(e) => setPassword(e.target.value)} />
          <input type="text" placeholder="Name" value={name} onChange={(e) => setName(e.target.value)} />
          <input type="email" placeholder="Email" value={email} onChange={(e) => setEmail(e.target.value)} />
          <button type="submit">Create Account</button>
        </form>
      </div>

      <div>
        <h1>Login Page</h1>
        <form>
          <input type="text" placeholder="Username" value={username} onChange={(e) => setUsername(e.target.value)} />
          <input type="password" placeholder="Password" value={password} onChange={(e) => setPassword(e.target.value)} />
          <button type="submit">Login</button>
        </form>
      </div>
    </div>
  )
}

function get_name(user_id: number): string {

}

function recipes_page() {

}

function shopping_list_page() {

}

function 

export default App;