Esoteric Calculation Engine (FSD & DDD approach)
A professional-grade cross-platform application designed for complex numerological and psychotype calculations. This project focuses on Clean Architecture, Domain-Driven Design (DDD), and modular logic isolation.

🚀 Technical Overview
The project was built to solve the complexity of esoteric data processing without relying on heavy external dependencies. It demonstrates how to handle complex business logic within isolated "Engines".

Core Architecture: Modular DDD-inspired structure.

Business Logic: Custom-built calculation engines (Numerology, Matrix of Fate, Psychotype).

Data Persistence: Custom JSON-based local storage system (no external SQL overhead).

Visualization: Custom-drawn matrix grids and data charts.

Platform Support: Cross-platform (Android, iOS, macOS, Windows, Linux, Web).

🧠 Architectural Highlights
Isolation (Engines): Each esoteric domain (Numerology, Psychotypes, etc.) is fully encapsulated in its own Engine class. This allows for unit testing and independent scaling.

State & Data: Implemented a custom JSON Storage Service to manage data serialization/deserialization directly to the device file system via path_provider.

UI/Logic Decoupling: The UI layer is purely reactive; it communicates with business logic through defined interfaces, ensuring that the calculation engine is agnostic of the platform it runs on.

🛠 Tech Stack
Language: Dart

Framework: Flutter

Key Packages: syncfusion_flutter_pdfviewer, pdf, printing (for report generation).

Build System: Gradle Kotlin DSL, Xcode integration, CMake (for Desktop).

💡 Why this project?
This repository serves as a demonstration of my ability to:

Design complex business domains from scratch.

Implement clean, maintainable architecture.

Handle complex data structures and local I/O operations without over-engineering.

Note: This is a showcase repository. Commercial code, private algorithms, and sensitive data are excluded.
