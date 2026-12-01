import { useState } from "react";

function LoginPage() {
  const [username, setUsername] = useState("");
  const [password, setPassword] = useState("");
  const [name, setName] = useState("");
  const [email, setEmail] = useState("");
  const userId: number | null = null;
  const currentName = "";

  const [dietaryRestrictions, setDietaryRestrictions] = useState<string[]>([]);
  const [userDietaryRestrictions, setUserDietaryRestrictions] = useState<string[]>([]);

  return (
    <div>
      <div>
        {userId ? <h1>Welcome, {currentName}</h1> : <h1>Please log in</h1>}
      </div>

      <div>
        <h1>Create Account</h1>
        <form>
          <input
            type="text"
            placeholder="Username"
            value={username}
            onChange={(event) => setUsername(event.target.value)}
          />
          <input
            type="password"
            placeholder="Password"
            value={password}
            onChange={(event) => setPassword(event.target.value)}
          />
          <input
            type="text"
            placeholder="Name"
            value={name}
            onChange={(event) => setName(event.target.value)}
          />
          <input
            type="email"
            placeholder="Email"
            value={email}
            onChange={(event) => setEmail(event.target.value)}
          />
          <button type="submit">Create Account</button>
        </form>
      </div>

      <div>
        <h1>Login Page</h1>
        <form>
          <input
            type="text"
            placeholder="Username"
            value={username}
            onChange={(event) => setUsername(event.target.value)}
          />
          <input
            type="password"
            placeholder="Password"
            value={password}
            onChange={(event) => setPassword(event.target.value)}
          />
          <button type="submit">Login</button>
        </form>
      </div>

      <div>
        <h1>Dietary Restrictions</h1>
        <form>
          <label htmlFor="dietaryRestrictions">Select dietary restrictions:</label>
          <select
            id="dietaryRestrictions"
            name="dietaryRestrictions"
            multiple
            value={userDietaryRestrictions}
            onChange={(e) => {

        </form>
      </div>
    </div>
  );
}

export default LoginPage;
