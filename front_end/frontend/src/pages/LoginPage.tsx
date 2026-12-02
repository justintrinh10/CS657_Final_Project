import { useState, useEffect } from "react";
import {
  addUserDietaryRestriction,
  createUser,
  getDietaryRestrictionOptions,
  getUserById,
  getUserDietaryRestrictions,
  loginUser,
  removeUserDietaryRestriction,
  type DietaryRestrictionOption,
} from "../services/api";

function LoginPage({
  userId,
  setUserId,
}: {
  userId: number | null;
  setUserId: (userId: number | null) => void;
}) {
  const [loginUsername, setLoginUsername] = useState("");
  const [loginPassword, setLoginPassword] = useState("");
  const [name, setName] = useState("");
  const [email, setEmail] = useState("");
  const [newUsername, setNewUsername] = useState("");
  const [newPassword, setNewPassword] = useState("");
  const [error, setError] = useState("");
  const [currentName, setCurrentName] = useState<string | null>(null);
  const [dietaryOptions, setDietaryOptions] = useState<DietaryRestrictionOption[]>([]);
  const [dietaryRestrictions, setDietaryRestrictions] = useState<DietaryRestrictionOption[]>([]);
  const [selectedRestriction, setSelectedRestriction] = useState("");

  useEffect(() => {
    if (userId === null) return;

    (async () => {
      try {
        const [userData, options, restrictions] = await Promise.all([
          getUserById(userId),
          getDietaryRestrictionOptions(),
          getUserDietaryRestrictions(userId),
        ]);
        setCurrentName(userData.name);
        setDietaryOptions(options);
        setDietaryRestrictions(restrictions);
      } catch (error) {
        console.error("Failed to load user details", error);
        setError("Failed to load user details and dietary restrictions");
      }
    })();
  }, [userId]);

  function handleLogout() {
    setUserId(null);
    setCurrentName(null);
    setDietaryOptions([]);
    setDietaryRestrictions([]);
    setSelectedRestriction("");
    setError("");
  }

  async function handleAddRestriction() {
    if (userId === null || !selectedRestriction) return;

    try {
      await addUserDietaryRestriction(userId, selectedRestriction);
      setDietaryRestrictions(await getUserDietaryRestrictions(userId));
      setSelectedRestriction("");
      setError("");
    } catch (error) {
      setError(error instanceof Error ? error.message : "Failed to add dietary restriction");
    }
  }

  async function handleRemoveRestriction(dietaryId: number) {
    if (userId === null) return;

    try {
      await removeUserDietaryRestriction(userId, dietaryId);
      setDietaryRestrictions(await getUserDietaryRestrictions(userId));
      setError("");
    } catch (error) {
      setError(error instanceof Error ? error.message : "Failed to remove dietary restriction");
    }
  }

  async function handleLogin() {
    try {
      setUserId(await loginUser(loginUsername, loginPassword));
      setError("");
    } catch {
      setError("Login failed");
    }
  }

  async function handleCreateAccount() {
    try {
      setUserId(await createUser({name, email, username: newUsername, password: newPassword,}));
      setError("");
    } catch (error) {
      setError(error instanceof Error ? error.message : "Could not create account");
    }
  }

  return (
    <section className="auth-page">
      {userId !== null ? (
        <>
          <h1>Welcome!</h1>
          <p>You are logged in as user {currentName}.</p>
          <div className="auth-form dietary-restrictions-card">
            <h2>Dietary restrictions</h2>
            <div className="dietary-restriction-controls">
              <select
                value={selectedRestriction}
                onChange={(event) => setSelectedRestriction(event.target.value)}
              >
                <option value="">Choose a restriction</option>
                {dietaryOptions.map((option) => (
                  <option key={option.dietary_id} value={option.name}>{option.name}</option>
                ))}
              </select>
              <button
                type="button"
                disabled={!selectedRestriction}
                onClick={handleAddRestriction}
              >
                Add
              </button>
            </div>
            {error && <p>{error}</p>}
            <ul className="dietary-restriction-list">
              {dietaryRestrictions.map((restriction) => (
                <li key={restriction.dietary_id}>
                  {restriction.name}
                  <button
                    type="button"
                    onClick={() => handleRemoveRestriction(restriction.dietary_id)}
                  >
                    x
                  </button>
                </li>
              ))}
            </ul>
          </div>
          <button type="button" onClick={handleLogout}>Log out</button>
        </>
      ) : (
        <>
          <h1>Please log in</h1>
          {error && <p>{error}</p>}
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
