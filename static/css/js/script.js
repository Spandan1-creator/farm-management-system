
// Display today's date on the dashboard

const dateElement = document.getElementById("today-date");

if (dateElement) {
    const today = new Date();

    dateElement.textContent =
        "🌱 " + today.toLocaleDateString("en-GB", {
            day: "numeric",
            month: "long",
            year: "numeric"
        });
}
