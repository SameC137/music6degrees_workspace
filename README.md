# Music Six Degrees Workspace

This is the workspace for the Music Six Degrees project.

## Project Structure

- `artist_connection/`: The main Next.js web application (included as a Git submodule).
- `db/`: Database configuration and scripts.
- `data/dump/`: Folder where required MusicBrainz DB dumps should be placed.

## Getting Started

### Using VS Code Dev Containers (Recommended)

This project includes a Dev Container configuration to set up your environment with all necessary dependencies, PostgreSQL database, and services.

1. **Clone the repository with submodules**:
   ```bash
   git clone --recursive <repository-url>
   ```
2. **Download and place MusicBrainz DB dumps** in `data/dump/`. The following dump files are required:
   - `artist`
   - `artist_type`
   - `artist_credit`
   - `artist_credit_name`
   - `recording`
   - `release`
   - `l_artist_artist`
   - `link`
   - `link_type`
   - `tag`
   - `artist_tag`
   - `isrc`
3. **Open in Dev Container**:
   - Open the workspace root folder in VS Code.
   - Click **Reopen in Container** when prompted (or open the Command Palette and select `Dev Containers: Reopen in Container`).
   - The database will automatically initialize and import the dumps from `data/dump/`.

### Run Locally

Refer to the [artist_connection/README.md](file:///workspace/artist_connection/README.md) for application-specific local setup and configuration.
