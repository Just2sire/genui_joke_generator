# 🃏 AI Joke Generator

> **Unleash the power of AI to tickle your funny bone!**
>
> *Warning: Side effects may include uncontrollable laughter, groaning at puns, and a sudden appreciation for artificial intelligence.*

Welcome to the **AI Joke Generator**, a next-gen Flutter application that uses Advanced Google Generative AI to craft custom jokes, riddles, and tongue-twisters just for you. Whether you need a dad joke to annoy your friends or a clever riddle to stump your colleagues, we've got you covered.

## ✨ Features

- **🚀 AI-Powered Comedy**: Taps into Google's Generative AI to generate unique and context-aware jokes.
- **🎨 Dynamic UI**: Built with `genui` for a responsive and adaptive user interface.
- **🧩 Diverse Categories**: Riddles, Puns, Dad Jokes, and more!
- **💙 Built with Flutter**: Smooth performance on Android, iOS, and Web.

## 🛠️ Tech Stack

This project showcases the power of combining modern UI frameworks with Generative AI:

- **[Flutter](https://flutter.dev/)**: The UI toolkit for building beautiful, natively compiled applications.
- **[GenUI](https://pub.dev/packages/genui)**: A framework for building generative UIs.
- **[genui_google_generative_ai](https://pub.dev/packages/genui_google_generative_ai)**: The bridge connecting our app to Google's powerful LLMs.

## 🔑 Prerequisites

To run this application, you **MUST** have a valid API key from Google AI Studio. The magic doesn't happen without it!

1. Go to **[Google AI Studio](https://aistudio.google.com/)**.
2. Sign in with your Google account.
3. Click on **"Get API key"**.
4. Copy your key. You'll need it to configure the app.

## 🚀 Getting Started

Follow these steps to get the laughter flowing:

### 1. Clone the Repository

```bash
git clone https://github.com/Just2sire/genui_joke_generator.git
cd genui_joke_generator
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Configure API Key

Create a `.env` file in the root directory (or follow the specific configuration implementation in `lib/`) and add your key:

```env
GOOGLE_API_KEY=your_api_key_here
```

*(Note: Check the codebase for the exact method of API key injection, e.g., passing it as a run argument or a config file)*

### 4. Run the App

```bash
flutter run
```

## 🤝 Contributing

Got a better way to structure a joke? Found a bug that isn't funny? Contributions are welcome!

1. Fork the Project
2. Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3. Commit your Changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the Branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

Distributed under the MIT License. See `LICENSE` for more information.

---

*Made with ❤️ and a bit of 🤖 by [Your Name]*
