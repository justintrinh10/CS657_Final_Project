import "./SearchBar.css";

function SearchBar({
  search,
  setSearch,
  onSearch,
}: {
  search: string;
  setSearch: (search: string) => void;
  onSearch: () => void;
}) {
  return (
    <form
      className="search-container"
      onSubmit={(event) => {
        event.preventDefault();
        onSearch();
      }}
    >
      <input
        type="text"
        placeholder="Search recipes..."
        value={search}
        onChange={(e) => setSearch(e.target.value)}
      />

      <button type="submit">
        Search
      </button>
    </form>
  );
}

export default SearchBar;
