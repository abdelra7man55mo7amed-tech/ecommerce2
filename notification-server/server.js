const express = require("express");
const admin = require("firebase-admin");
const cors = require("cors");

const app = express();
app.use(express.json());
app.use(cors());

const serviceAccount = require("./serviceAccountKey.json");

admin.initializeApp({
  credential: admin.credential.cert(serviceAccount),
});

app.post("/send", async (req, res) => {
  console.log("🔥 REQUEST ARRIVED");
  console.log(req.body);

  const { token, title, body } = req.body;

  try {
    const response = await admin.messaging().send({
  token: token,

  notification: {
    title: title,
    body: body,
  },

  android: {
    priority: "high",
    notification: {
      channelId: "channel_id",
      sound: "default",
    },
  },

  data: {
    click_action: "FLUTTER_NOTIFICATION_CLICK",
  },
});

    console.log("✅ Sent:", response);
    res.json(response);

  } catch (err) {
    console.log("❌ ERROR:", err);
    res.status(500).send(err);
  }
});

app.listen(3000, () => {
  console.log("Server running 🚀");
});