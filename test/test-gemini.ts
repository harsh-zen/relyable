import { google } from "@ai-sdk/google";
import { generateText } from "ai";
import * as dotenv from "dotenv";

// Load environment variables
dotenv.config();

async function testGeminiIntegration() {
  console.log("Testing Gemini Integration...\n");

  // Check if API key is set
  if (!process.env.GOOGLE_GENERATIVE_AI_API_KEY) {
    console.error(
      "❌ Error: GOOGLE_GENERATIVE_AI_API_KEY is not set in .env file",
    );
    process.exit(1);
  }

  console.log("✅ API Key found");
  console.log("🤖 Model: gemini-flash-latest\n");

  try {
    const model = google("gemini-flash-latest");

    console.log("📤 Sending test message...");
    const { text } = await generateText({
      model,
      prompt: "Say 'Hello from Gemini!' and nothing else.",
    });

    console.log("📥 Response received:\n");
    console.log(text);
    console.log("\n✅ Gemini integration is working correctly!");
  } catch (error: any) {
    console.error("\n❌ Error testing Gemini integration:");
    console.error(error.message);

    if (error.message.includes("API key")) {
      console.error(
        "\n💡 Make sure your GOOGLE_GENERATIVE_AI_API_KEY is valid",
      );
    }

    process.exit(1);
  }
}

testGeminiIntegration();
