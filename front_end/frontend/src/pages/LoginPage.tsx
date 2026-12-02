import { useState, useEffect } from "react";
import { createUser, loginUser, getUserById } from "../services/api";

function LoginPage() {
  const [user, setUser] = useState<number | null>(null);
  const [loginUsername, setLoginUsername] = useState("");
  const [loginPassword, setLoginPassword] = useState("");
  const [name, setName] = useState("");
  const [email, setEmail] = useState("");
  const [newUsername, setNewUsername] = useState("");
  const [newPassword, setNewPassword] = useState("");
  const [error, setError] = useState("");
  const [currentName, setCurrentName] = useState<string | null>(null);

  useEffect(() => {
    if (user) {
      (async () => {
        try {
          const userData = await getUserById(user);
          setCurrentName(userData.name);
        } catch (error) {
          console.error("Failed to fetch user data", error);
        }
      })();
    }
  }, [user]);

  async function handleLogin() {
    try {
      setUser(await loginUser(loginUsername, loginPassword));
      setError("");
    } catch {
      setError("Login failed");
    }
  }

  async function handleCreateAccount() {
    try {
      setUser(await createUser({name, email, username: newUsername, password: newPassword,}));
      setError("");
    } catch (error) {
      setError(error instanceof Error ? error.message : "Could not create account");
    }
  }

  return (
    <section className="auth-page">
      {user ? (
        <>
          <h1>Welcome!</h1>
          <p>You are logged in as user {currentName}.</p>
          <button type="button" onClick={() => setUser(null)}>Log out</button>
        </>
      ) : (
        <>
          <h1>Please log in</h1>
          {error && <p role="alert">{error}</p>}
          <div className="auth-forms">
            <div className="auth-form">
              <h2>Login</h2>
              <input
                type="text"
                placeholder="Username"
                value={loginUsername}
                onChange={(event) => setLoginUsername(event.target.value)}
              />
              <input
                type="password"
                placeholder="Password"
                value={loginPassword}
                onChange={(event) => setLoginPassword(event.target.value)}
              />
              <button
                type="button"
                disabled={!loginUsername || !loginPassword}
                onClick={handleLogin}
              >
                Login
              </button>
            </div>

            <div className="auth-form">
              <h2>Create Account</h2>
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
              <input
                type="text"
                placeholder="Username"
                value={newUsername}
                onChange={(event) => setNewUsername(event.target.value)}
              />
              <input
                type="password"
                placeholder="Password"
                value={newPassword}
                onChange={(event) => setNewPassword(event.target.value)}
              />
              <button
                type="button"
                disabled={!name || !email || !newUsername || !newPassword}
                onClick={handleCreateAccount}
              >
                Create Account
              </button>
            </div>
          </div>
        </>
      )}
    </section>
  );
}

export default LoginPage;
