# Declarative HTML Generation using a Monadic Component DSL in Haskell

A minimal and composable DSL for declarative HTML generation in Haskell, inspired by Elm and React.

## Design Principles and Features

This system is built around foundational functional programming concepts to
achieve clarity and strong separation of concerns.

- Monadic HTML Combinators: A set of higher-order functions (div_, button_, tag)
  that form the DSL. These are built on the ComponentM monad, facilitating the
  compositional, declarative construction of the HTML document tree.

- View/Effect Separation: The core type signature, Component msg, ensures a
  strict separation between the view definition and the eventual messages (msg)
  or side-effects of the application.

- Efficient String Accumulation: The DSL utilizes the Writer String Monad as its
  underlying mechanism for efficient, implicit accumulation of the final HTML
  output string, abstracting away manual string concatenation for the user.

- State Management Demonstration: The bundled example integrates this pure view
  layer with a stateful WAI application, demonstrating how server-side state
  (managed via IORef) can drive the rendering of the component tree.


## Core DSL Mechanism (Component Rendering)

The view generation process is driven entirely by the Monad structure defined in `Components.Core`.

The Monad: `ComponentM msg a` is defined as a newtype wrapper around `Writer String a`.

String Generation: Functions like text and tag utilize the MonadWriter instance's tell function to append HTML strings to the accumulated output buffer inside the Writer context.

Compilation: The final renderPage function executes the underlying `Writer String` computation using execWriter, retrieving the complete, concatenated HTML string.

This approach ensures that HTML composition is declarative and that the resulting component structure is a purely functional representation of the intended view.

## Setup and Running

This project uses Cabal as the build tool.

### Prerequisites

You need to have the following installed:

- GHC (Haskell Compiler)
- Cabal (Haskell Build Tool)

### Building and Running

Build the project:

```
cabal build
```

Run the executable:

```
cabal run
```

The server will start on http://localhost:8080/, demonstrating the view layer reacting to state changes driven by URL query parameters.
