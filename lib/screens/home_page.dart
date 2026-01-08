import "package:flutter/material.dart";
import "package:flutter_dotenv/flutter_dotenv.dart";
import "package:genui/genui.dart";
import "package:genui_google_generative_ai/genui_google_generative_ai.dart";

import "../services/json_schema.dart";

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final A2uiMessageProcessor _a2uiMessageProcessor;
  late final GenUiConversation _genUiConversation;

  final List<String> _surfaceIds = <String>[];
  final TextEditingController _textController = TextEditingController();

  @override
  void initState() {
    super.initState();

    final apiKey = dotenv.env["GEMINI_API_KEY"];

    const String systemPrompt = """
        You are an expert in creating funny riddles.
        Every time I give you a word, you should generate UI that
        displays one new riddle related to that word.
        Each riddle should have both a question and an answer.
        """;

    final Catalog catalog = CoreCatalogItems.asCatalog().copyWith([riddleCard]);

    // Create a A2uiMessageProcessor with a widget catalog.
    // The CoreCatalogItems contain basic widgets
    //for text, markdown, and images.
    _a2uiMessageProcessor = A2uiMessageProcessor(catalogs: <Catalog>[catalog]);

    // Create a ContentGenerator to communicate with the LLM.
    // Provide system instructions and the tools from the A2uiMessageProcessor.
    final GoogleGenerativeAiContentGenerator contentGenerator =
        GoogleGenerativeAiContentGenerator(
          catalog: catalog,
          systemInstruction: systemPrompt,
          apiKey: apiKey,
          // Or set GEMINI_API_KEY environment variable.
        );

    // Create the GenUiConversation to orchestrate everything.
    _genUiConversation = GenUiConversation(
      a2uiMessageProcessor: _a2uiMessageProcessor,
      contentGenerator: contentGenerator,
      onSurfaceAdded: _onSurfaceAdded, // Added in the next step.
      onSurfaceDeleted: _onSurfaceDeleted, // Added in the next step.
    );
  }

  // Send a message containing the user's [text] to the agent.
  void _sendMessage(String text) {
    if (text.trim().isEmpty) return;
    _genUiConversation.sendRequest(UserMessage.text(text));
  }

  // A callback invoked by the [GenUiConversation] when a new
  // UI surface is generated. Here, the ID is stored so the
  // build method can create a GenUiSurface to display it.
  void _onSurfaceAdded(SurfaceAdded update) {
    setState(() {
      _surfaceIds.add(update.surfaceId);
    });
  }

  // A callback invoked by GenUiConversation when a UI surface is removed.
  void _onSurfaceDeleted(SurfaceRemoved update) {
    setState(() {
      _surfaceIds.remove(update.surfaceId);
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    _genUiConversation.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Joke Generator")),
      body: Column(
        children: [
          Expanded(
            child: ValueListenableBuilder(
              valueListenable: _genUiConversation.isProcessing,
              builder: (context, isProcessing, child) {
                if (isProcessing) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (_surfaceIds.isEmpty) {
                  return const Center(
                    child: Text(
                      "No jokes generated yet.\nEnter a word to start!",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  );
                }

                return ListView.builder(
                  itemCount: _surfaceIds.length,
                  itemBuilder: (context, index) {
                    // For each surface, create a GenUiSurface
                    //to display it.
                    final id = _surfaceIds[index];
                    return GenUiSurface(
                      host: _genUiConversation.host,
                      surfaceId: id,
                    );
                  },
                );
              },
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: ValueListenableBuilder(
                      valueListenable: _genUiConversation.isProcessing,
                      builder: (context, isProcessing, child) {
                        return TextField(
                          controller: _textController,
                          enabled: !isProcessing,
                          decoration: const InputDecoration(
                            hintText: "Enter a message",
                            enabledBorder: UnderlineInputBorder(),
                            border: UnderlineInputBorder(
                              borderSide: BorderSide(color: Colors.grey),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  ElevatedButton(
                    onPressed: () {
                      // Send the user's text to the agent.
                      _sendMessage(_textController.text);
                      _textController.clear();
                    },
                    child: const Text("Send"),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
/*
import "package:flutter/material.dart";
import "package:flutter_dotenv/flutter_dotenv.dart";
import "package:genui/genui.dart";
import "package:genui_google_generative_ai/genui_google_generative_ai.dart";

import "../services/json_schema.dart";

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final A2uiMessageProcessor _a2uiMessageProcessor;
  late final GenUiConversation _genUiConversation;

  final List<String> _surfaceIds = <String>[];
  final TextEditingController _textController = TextEditingController();

  @override
  void initState() {
    super.initState();

    final apiKey = dotenv.env["GEMINI_API_KEY"];

    const String systemPrompt = """
        You are an expert in creating funny riddles.
        Every time I give you a word, you should generate UI that
        displays one new riddle related to that word.
        Each riddle should have both a question and an answer.
        """;

    final Catalog catalog = CoreCatalogItems.asCatalog().copyWith([riddleCard]);

    // Create a A2uiMessageProcessor with a widget catalog.
    // The CoreCatalogItems contain basic widgets
    //for text, markdown, and images.
    _a2uiMessageProcessor = A2uiMessageProcessor(catalogs: <Catalog>[catalog]);

    // Create a ContentGenerator to communicate with the LLM.
    // Provide system instructions and the tools from the A2uiMessageProcessor.
    final GoogleGenerativeAiContentGenerator contentGenerator =
        GoogleGenerativeAiContentGenerator(
          catalog: catalog,
          systemInstruction: systemPrompt,
          apiKey: apiKey,
          // Or set GEMINI_API_KEY environment variable.
        );

    // Create the GenUiConversation to orchestrate everything.
    _genUiConversation = GenUiConversation(
      a2uiMessageProcessor: _a2uiMessageProcessor,
      contentGenerator: contentGenerator,
      onSurfaceAdded: _onSurfaceAdded, // Added in the next step.
      onSurfaceDeleted: _onSurfaceDeleted, // Added in the next step.
    );
  }

  // Send a message containing the user's [text] to the agent.
  void _sendMessage(String text) {
    if (text.trim().isEmpty) return;
    _genUiConversation.sendRequest(UserMessage.text(text));
  }

  // A callback invoked by the [GenUiConversation] when a new
  // UI surface is generated. Here, the ID is stored so the
  // build method can create a GenUiSurface to display it.
  void _onSurfaceAdded(SurfaceAdded update) {
    setState(() {
      _surfaceIds.add(update.surfaceId);
    });
  }

  // A callback invoked by GenUiConversation when a UI surface is removed.
  void _onSurfaceDeleted(SurfaceRemoved update) {
    setState(() {
      _surfaceIds.remove(update.surfaceId);
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    _genUiConversation.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Joke Generator")),
      body: Column(
        children: [
          Expanded(
            child: ValueListenableBuilder(
              valueListenable: _genUiConversation.isProcessing,
              builder: (context, isProcessing, child) {
                if (isProcessing) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (_surfaceIds.isEmpty) {
                  return const Center(
                    child: Text(
                      "No jokes generated yet.\nEnter a word to start!",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  );
                }

                return ListView.builder(
                  itemCount: _surfaceIds.length,
                  itemBuilder: (context, index) {
                    // For each surface, create a GenUiSurface
                    //to display it.
                    final id = _surfaceIds[index];
                    return GenUiSurface(
                      host: _genUiConversation.host,
                      surfaceId: id,
                    );
                  },
                );
              },
            ),
            // child: ListView.builder(
            //   itemCount: _surfaceIds.length,
            //   itemBuilder: (context, index) {
            //     // For each surface, create a GenUiSurface
            //     //to display it.
            //     final id = _surfaceIds[index];
            //     return GenUiSurface(
            //       host: _genUiConversation.host,
            //       surfaceId: id,
            //     );
            //   },
            // ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _textController,
                      enabled: !_genUiConversation.isProcessing.value,
                      decoration: const InputDecoration(
                        hintText: "Enter a message",
                        enabledBorder: UnderlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  ElevatedButton(
                    onPressed: () {
                      // Send the user's text to the agent.
                      _sendMessage(_textController.text);
                      _textController.clear();
                    },
                    child: const Text("Send"),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
*/