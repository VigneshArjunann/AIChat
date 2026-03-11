const functions = require("firebase-functions");
// const admin = require("firebase-admin");

// admin.initializeApp();

// exports.chatAi = functions.region('asia-south1').https.onRequest(async (req, res) => {
//   const prompt = req.body.prompt || "Hello";
//   res.json({ response: `You sent: ${prompt}` });
// });


const { onRequest } = require("firebase-functions/v2/https");

exports.myFunction = onRequest(
  { region: "asia-south1" },
  (req, res) => {
    res.send("Hello World");
  }
);

// const functions = require("firebase-functions");
// const admin = require("firebase-admin");
// const fetch = require("node-fetch"); // if calling OpenAI API

// admin.initializeApp();
// const db = admin.firestore();

// // Callable function for AI response
// exports.getAiResponse = functions.https.onCall(async (data) => {
//   const prompt = data.prompt;

//   if (!prompt) {
//     throw new functions.https.HttpsError(
//       "invalid-argument",
//       "Prompt is required"
//     );
//   }

//   try {
//     // Example: call OpenAI API (replace with your AI backend)
//     const aiResponse = await fetch("https://api.openai.com/v1/chat/completions", {
//       method: "POST",
//       headers: {
//         "Authorization": `Bearer ${process.env.OPENAI_API_KEY}`,
//         "Content-Type": "application/json"
//       },
//       body: JSON.stringify({
//         model: "gpt-4",
//         messages: [{ role: "user", content: prompt }]
//       })
//     });

//     const json = await aiResponse.json();
//     const responseText = json.choices[0].message.content;

//     // Save to Firestore
//     const docRef = await db.collection("ai_responses").add({
//       prompt: prompt,
//       response: responseText,
//       createdAt: admin.firestore.FieldValue.serverTimestamp()
//     });

//     return { id: docRef.id, response: responseText };
//   } catch (error) {
//     throw new functions.https.HttpsError("internal", error.message);
//   }
// });