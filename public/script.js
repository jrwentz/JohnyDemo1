// Display current timestamp when page loads
document.addEventListener('DOMContentLoaded', function() {
    const timestampElement = document.getElementById('timestamp');
    const now = new Date();
    timestampElement.textContent = now.toLocaleString();

    // Initialize visit counter from localStorage
    let visitCount = localStorage.getItem('visitCount');
    if (!visitCount) {
        visitCount = 0;
    }
    visitCount = parseInt(visitCount) + 1;
    localStorage.setItem('visitCount', visitCount);
    
    const counterElement = document.getElementById('visitCounter');
    counterElement.textContent = `You've visited this page ${visitCount} time${visitCount !== 1 ? 's' : ''}!`;

    // Interactive button demo
    const demoButton = document.getElementById('demoButton');
    const demoText = document.getElementById('demoText');
    let clickCount = 0;

    const messages = [
        "🎉 Great job! You just triggered a JavaScript event!",
        "🚀 Docker containers can run this exact code anywhere!",
        "⚡ CI/CD pipelines automate deployments like magic!",
        "🌍 Terraform can deploy this to the cloud!",
        "🔄 GitHub tracks every change to this code!",
        "💡 DevOps makes development and operations seamless!",
        "🎯 You're learning modern software practices!",
        "✨ Keep clicking to see more messages!"
    ];

    demoButton.addEventListener('click', function() {
        clickCount++;
        const messageIndex = (clickCount - 1) % messages.length;
        demoText.textContent = messages[messageIndex];
        
        // Add a little animation
        demoText.style.opacity = '0';
        setTimeout(() => {
            demoText.style.transition = 'opacity 0.5s';
            demoText.style.opacity = '1';
        }, 50);
    });
});

// Log to console for demo purposes
console.log('🚀 Welcome to the DevOps Learning Demo!');
console.log('This website is served from a Docker container using nginx.');
console.log('Check out the Dockerfile and GitHub Actions workflow in the repository!');
