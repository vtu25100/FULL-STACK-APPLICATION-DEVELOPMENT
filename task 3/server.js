const express = require("express");
const bodyParser = require("body-parser");
const cors = require("cors");

const app = express();
const PORT = 3000;

// Middleware
app.use(cors());
app.use(bodyParser.json());
app.use(express.static("public"));

// Temporary storage (acts like database)
let students = [];

// API to receive form data
app.post("/add-student", (req, res) => {
    const { name, age, course, email } = req.body;

    if (!name || !age || !course || !email) {
        return res.json({ message: "All fields required!" });
    }

    const student = { name, age, course, email };
    students.push(student);

    res.json({ message: "Student added successfully!" });
});

// API to get students
app.get("/students", (req, res) => {
    res.json(students);
});

app.listen(PORT, () => {
    console.log(`Server running on http://localhost:${PORT}`);
});