If you're just looking to play click [Azordle](https://www.awparr.com/azordle/)

# Azordle

This is yet another variation of Wordle.

I wrote it as a project to learn typescript and React.
It's similar to Wordle but I changed the help you get after each guess, so it's not a direct clone.

Instead of being told if the letter is in the word but wrong place, you just get an indication on whether the word you have chosen is before or after the corresponding letter in the alphabet.

Just like Wordle it's quite fun to play. Enjoy.

## Building and Running with Docker

You can build and run Azordle inside an isolated Ubuntu 22.04 + Node.js 16.20.2 container without installing Node or any npm packages on your host machine.

### Prerequisites

- Docker and Docker Compose (e.g. Docker Desktop on macOS)

### Run the app (development server)

Build the Ubuntu image and start the app with hot-reloading:

```bash
docker compose up --build
```

Once compiled, open:

- <http://localhost:3000/azordle/>

(Using the trailing slash ensures relative assets like `index.css` resolve cleanly.)

The project directory is bind-mounted into the container at `/app`, so any edits you make on your Mac are reflected immediately inside the container. `node_modules` is stored in a separate Docker named volume (`azordle_node_modules`) so no npm packages are installed onto your host machine. (Docker may create an empty `node_modules` folder on your host as the volume mount point; it stays empty and is gitignored.)

To run in the background instead:

```bash
docker compose up -d
```

To stop the container:

```bash
docker compose down
```

### Build the production bundle

```bash
docker compose --profile build run --rm build
```

This runs `npm run build` with `CI=true` inside the Ubuntu container and writes the optimized bundle to `./build`. Note that because `package.json` sets `"homepage": "https://andrewparr.github.io/azordle"`, the production build assumes it is hosted under `/azordle/`.

### Run an interactive shell or tests

Open a shell inside the Ubuntu container:

```bash
docker compose run --rm azordle bash
```

Run tests:

```bash
docker compose run --rm azordle npm test
```

### Refreshing dependencies after changing `package.json` / `package-lock.json`

Rebuild the image and recreate the `node_modules` volume:

```bash
docker compose down -v
docker compose up --build
```
