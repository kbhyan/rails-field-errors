# Rails Field Errors Tutorial

This repository accompanies my Medium tutorial on customizing Rails form field
error rendering with `ActionView::Base.field_error_proc` and Tailwind CSS.

The app is a small Rails project with a `Post` model used to demonstrate:

- Rails validation errors
- Custom field error rendering via field_error_proc
- Tailwind styling for invalid fields and inline error text

## Tech Stack

- Ruby on Rails 8
- SQLite
- Tailwind CSS

## Quick Start (Local)

1. Install dependencies:

	```bash
	bundle install
	```

2. Set up the database:

	```bash
	bin/rails db:setup
	```

3. Start the app:

	```bash
	bin/dev
	```

4. Open `http://localhost:3000`.

## Dev Container Support

This project is ready to run in a development container (devcontainer).

- Open the repository in VS Code.
- Reopen in container when prompted.
- Run:

  ```bash
  bin/setup
  bin/dev
  ```

Using the devcontainer gives you a consistent environment for the tutorial,
including Ruby and toolchain dependencies preconfigured.

## Key File for Tutorial

The custom Rails field error rendering lives in:

- `config/initializers/field_error_proc.rb`

That initializer parses generated form input HTML, appends Tailwind error
classes, and renders inline error text next to invalid fields.
