async function checkHealth() {
    const status = document.getElementById("status");
    const updated = document.getElementById("updated");

    try {
        const response = await fetch("/health", {
            cache: "no-store",
            signal: AbortSignal.timeout(3000)
        });

        if (!response.ok) {
            throw new Error("Health check failed");
        }

        status.textContent = "● Application Online";
        status.style.color = "#4ade80";

    } catch (error) {
        status.textContent = "● Application Offline";
        status.style.color = "#f87171";
    }

    updated.textContent =
        "Last checked: " + new Date().toLocaleTimeString();
}

checkHealth();

setInterval(checkHealth, 5000);
