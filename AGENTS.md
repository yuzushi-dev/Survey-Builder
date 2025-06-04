# Repository Guidelines

## Repository Structure

The codebase is organized by feature with several key directories.

`src/components` contains reusable UI components. These components often rely on custom hooks from `src/hooks` to manage state and fetch data.

`src/pages` composes these components into full pages and invokes services to perform data operations.

`src/services` wrap all Supabase API logic, providing a clean interface for hooks and pages.

`src/contexts` and `src/providers` share global state across the app, enabling components to access shared data without prop drilling.

`src/integrations/supabase` holds the generated Supabase client along with TypeScript types.

`src/utils` offers helper functions used throughout the project, such as popup blockers and type mappers.

Hooks frequently call services, and components depend on hooks for business logic, illustrating cross-module interaction.
