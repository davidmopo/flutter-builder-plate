# AI Integration - Quick Setup Guide

## 🚀 Quick Start (5 Minutes)

### Step 1: Get Your API Keys

#### Option A: OpenAI (Recommended for beginners)
1. Visit: https://platform.openai.com/api-keys
2. Sign up or log in
3. Click "Create new secret key"
4. Name it: "Flutter App"
5. Copy the key (starts with `sk-`)

**Cost:** Pay-as-you-go, ~$0.002 per 1K tokens (very cheap for testing)

#### Option B: Google Gemini (Free tier available)
1. Visit: https://makersuite.google.com/app/apikey
2. Sign in with Google
3. Click "Create API key"
4. Copy the key

**Cost:** Free tier with 60 requests/minute

### Step 2: Add API Keys to Your App

1. Open the `.env` file in your project root
2. Add your API key(s):

```env
# Add at least one of these:
OPENAI_API_KEY=sk-your-actual-key-here
GEMINI_API_KEY=your-actual-key-here
```

3. Save the file

### Step 3: Run the App

```bash
flutter pub get
flutter run
```

### Step 4: Test AI Chat

1. Launch the app
2. Sign in (or complete onboarding if first launch)
3. On home screen, tap "Open AI Chat"
4. Type a message: "Hello, who are you?"
5. Wait for AI response
6. Try switching providers using the settings icon

## 🎯 What You Can Do

### Chat with AI
- Ask questions
- Get explanations
- Generate content
- Brainstorm ideas
- Get coding help

### Switch Providers
- Tap settings icon in AI Chat
- Choose OpenAI or Gemini
- Each has different strengths

### Example Prompts to Try

**General:**
- "Explain quantum computing in simple terms"
- "Write a short story about a robot"
- "Give me 5 healthy breakfast ideas"

**Flutter/Coding:**
- "How do I center a widget in Flutter?"
- "Explain the difference between StatefulWidget and StatelessWidget"
- "Write a function to validate an email address"

**Creative:**
- "Write a haiku about programming"
- "Create a marketing slogan for a coffee shop"
- "Suggest names for a pet cat"

## 🔧 Troubleshooting

### "API key not configured" Error
**Solution:** Make sure you added the API key to `.env` file and restarted the app

### "Failed to connect" Error
**Solution:** Check your internet connection

### "Invalid API key" Error
**Solution:** Double-check the API key in `.env` file (no extra spaces)

### No response from AI
**Solution:** 
1. Check if you have internet connection
2. Verify API key is correct
3. Check if you have API credits (OpenAI) or within rate limits (Gemini)

### App crashes on AI Chat
**Solution:** Make sure you ran `flutter pub get` after adding packages

## 💰 Cost Management

### OpenAI Pricing (as of 2024)
- GPT-3.5 Turbo: ~$0.002 per 1K tokens
- GPT-4: ~$0.03 per 1K tokens
- 1 token ≈ 4 characters
- Average chat message: 50-200 tokens

**Example:** 100 messages with GPT-3.5 ≈ $0.20

### Gemini Pricing
- Free tier: 60 requests/minute
- Generous limits for testing
- No credit card required

### Tips to Save Money
1. Start with Gemini (free)
2. Use GPT-3.5 instead of GPT-4
3. Keep messages concise
4. Set usage limits in API dashboard
5. Monitor usage regularly

## 🔒 Security Best Practices

### DO:
- ✅ Keep API keys in `.env` file
- ✅ Add `.env` to `.gitignore`
- ✅ Use environment variables
- ✅ Rotate keys if exposed
- ✅ Set usage limits

### DON'T:
- ❌ Commit `.env` to Git
- ❌ Share API keys publicly
- ❌ Hardcode keys in source code
- ❌ Use same key across multiple apps
- ❌ Ignore usage alerts

## 📊 Monitoring Usage

### OpenAI
1. Visit: https://platform.openai.com/usage
2. View usage by day/month
3. Set spending limits
4. Get email alerts

### Gemini
1. Visit: https://makersuite.google.com/
2. Check quota usage
3. Monitor rate limits

## 🎨 Customization

### Change Default Provider

Edit `lib/services/ai_service.dart`:
```dart
static AIProvider _currentProvider = AIProvider.gemini; // Change to gemini
```

### Change Default Model

Edit `lib/services/openai_service.dart`:
```dart
static const String _defaultModel = 'gpt-4'; // Use GPT-4
```

Edit `lib/services/gemini_service.dart`:
```dart
static const String _defaultModel = 'gemini-pro-vision'; // Use vision model
```

### Adjust Response Length

```dart
final response = await AIService.generateCompletion(
  prompt: 'Your prompt',
  maxTokens: 1000, // Increase for longer responses
  temperature: 0.7, // 0.0 = focused, 1.0 = creative
);
```

## 🚀 Advanced Features

### Streaming Responses (Real-time)

```dart
final stream = AIService.streamChat(messages);

await for (final chunk in stream) {
  // Display chunk as it arrives
  print(chunk);
}
```

### System Messages (Set AI Behavior)

```dart
final messages = [
  AIMessage.system('You are a helpful coding assistant specializing in Flutter.'),
  AIMessage.user('How do I create a button?'),
];

final response = await AIService.sendChat(messages);
```

### Temperature Control

```dart
// More focused/deterministic (0.0 - 0.3)
final response = await AIService.generateCompletion(
  prompt: 'Calculate 2+2',
  temperature: 0.1,
);

// More creative/random (0.7 - 1.0)
final response = await AIService.generateCompletion(
  prompt: 'Write a creative story',
  temperature: 0.9,
);
```

## 📱 Production Deployment

### For Production Apps:

1. **Use Backend Proxy**
   - Don't expose API keys in mobile app
   - Create backend API to proxy requests
   - Add authentication

2. **Implement Caching**
   - Cache common responses
   - Reduce API calls
   - Save costs

3. **Add Rate Limiting**
   - Limit requests per user
   - Prevent abuse
   - Control costs

4. **Error Handling**
   - Retry failed requests
   - Show user-friendly errors
   - Log errors for debugging

5. **Analytics**
   - Track usage patterns
   - Monitor costs
   - Optimize prompts

## 🆘 Getting Help

### API Issues
- OpenAI: https://help.openai.com/
- Gemini: https://ai.google.dev/docs

### Flutter Issues
- Flutter Docs: https://docs.flutter.dev/
- Stack Overflow: https://stackoverflow.com/questions/tagged/flutter

### This Project
- Check `FEATURE_3_IMPLEMENTATION.md` for details
- Review code comments
- Test with example prompts

## ✅ Checklist

Before using AI features:
- [ ] Got API key from OpenAI or Gemini
- [ ] Added key to `.env` file
- [ ] Ran `flutter pub get`
- [ ] Restarted the app
- [ ] Tested with a simple message
- [ ] Verified response appears
- [ ] Checked usage dashboard

## 🎉 You're Ready!

Your AI integration is complete and ready to use. Start chatting with AI and explore the possibilities!

**Happy coding!** 🚀

