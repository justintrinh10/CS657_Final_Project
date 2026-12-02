import { useState } from "react";
import "./App.css";
import LoginPage from "./pages/LoginPage";
import RecipesPage from "./pages/RecipesPage";
import ShoppingListPage from "./pages/ShoppingListPage";

type Page = "recipes" | "login" | "shopping-list";

function App() {
  const [page, setPage] = useState<Page>("recipes");
  const [userId, setUserId] = useState<number | null>(null);

  return (
    <>
      <nav>
        <button onClick={() => setPage("recipes")}>Recipes</button>
        <button onClick={() => setPage("login")}>Login</button>
        <button onClick={() => setPage("shopping-list")}>Shopping list</button>
      </nav>

      <main>
        {page === "recipes" && <RecipesPage userId={userId} />}
        {page === "login" && <LoginPage userId={userId} setUserId={setUserId} />}
        {page === "shopping-list" && <ShoppingListPage userId={userId} />}
      </main>
    </>
  );
}

export default App;
