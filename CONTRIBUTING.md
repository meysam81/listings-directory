# Contributing to Listings Directory

Thank you for your interest in contributing to the Listings Directory project! We welcome contributions of all kinds, including bug fixes, new features, documentation improvements, and more.

## Getting Started

1. **Fork the Repository**

   - Start by forking the [Listings Directory repository](https://github.com/meysam81/listings-directory) to your GitHub account.

2. **Clone Your Fork**

   - Clone the forked repository to your local machine:
     ```bash
     git clone https://github.com/your-username/listings-directory.git
     cd listings-directory
     ```

3. **Set Up the Development Environment**

   - Install [bun](https://bun.sh/), then the project dependencies:
     ```bash
     bun install
     ```

4. **Run the Project Locally**
   - The page needs a `listings.json`. Put one in `public/` (do not commit it; the
     [README](README.md#quick-start) has an example):
     ```bash
     cp /path/to/listings.json public/listings.json
     ```
   - Start the development server:
     ```bash
     bun run dev
     ```
   - Open your browser and navigate to `http://localhost:8080`. Set `PORT` to use another port.
   - To try the container image instead: `docker build -t listings-directory .`, then run it as
     the README describes.

### Project layout

| Path                  | What it is                                                          |
| --------------------- | ------------------------------------------------------------------- |
| `index.html`          | The single page                                                     |
| `src/index.js`        | All behaviour: loads `/listings.json`, tabs, sorting, dark mode     |
| `src/style.css`       | Tailwind CSS entry point                                            |
| `public/`             | Static files copied as they are (default icon, favicon)             |
| `Dockerfile`          | Builds with Bun, serves `dist/` with static-web-server on port 8080 |
| `docs/`, `mkdocs.yml` | The documentation site, built with mkdocs and published to Pages    |

## How to Contribute

### Reporting Issues

If you encounter any bugs or have suggestions for improvements, please open an issue in the [GitHub Issues section](https://github.com/meysam81/listings-directory/issues) with detailed information about the problem or idea.

### Code Contributions

1. **Create a Branch**

   - Create a new branch for your feature or bug fix:
     ```bash
     git checkout -b feature/your-feature-name
     ```

2. **Write Clear Commit Messages**

   - Use concise and descriptive commit messages to explain your changes.

3. **Lint and Test Your Code**

   - Run the linters (the project has no test suite):
     ```bash
     bun run lint     # eslint only
     just lint        # every pre-commit hook
     ```

4. **Submit a Pull Request**
   - Push your branch to your fork:
     ```bash
     git push origin feature/your-feature-name
     ```
   - Open a pull request (PR) to the `main` branch of the original repository. Make sure to include a clear description of the changes and reference any related issues.

### Writing Documentation

- Help improve the documentation by submitting edits to the `README.md` or the pages in `docs/`.
- Preview the docs site with `pip install -r requirements.txt` and then `just mkdocs`.
- Use clear and simple language, and include code examples where applicable.

### Suggesting Features

- Open an [issue](https://github.com/meysam81/listings-directory/issues) to propose new ideas or enhancements.

## Additional Resources

- [GitHub Documentation](https://docs.github.com/)
- [Issues and Bugs](https://github.com/meysam81/listings-directory/issues)
- [Project License](https://github.com/meysam81/listings-directory/blob/main/LICENSE)

Thank you for helping make Listings Directory better!
