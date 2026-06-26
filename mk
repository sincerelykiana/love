<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>M + K</title>

<style>
html, body {
    margin: 0;
    overflow: hidden;
    width: 100%;
    height: 100%;
    background: radial-gradient(circle at center,
        #15243d 0%,
        #0b1220 50%,
        #04070d 100%);
    font-family: "Brush Script MT", cursive;
}

canvas {
    position: absolute;
    inset: 0;
}

.message {
    position: absolute;
    top: 50%;
    left: 50%;
    transform: translate(-50%, -50%);
    text-align: center;
    opacity: 0;
    transition: opacity 2s ease;
    pointer-events: none;
}

.message.show {
    opacity: 1;
}

.message h1 {
    margin: 0;
    font-size: 5rem;
    color: white;
    text-shadow:
        0 0 15px #fff,
        0 0 30px #9ed8ff,
        0 0 60px #ffb6d9;
}

.message p {
    margin-top: 18px;
    font-size: 1.7rem;
    color: white;
    text-shadow:
        0 0 10px #fff,
        0 0 25px #9ed8ff;
}
</style>
</head>
<body>

<canvas id="canvas"></canvas>

<div class="message" id="message">
    <h1>Ik houd van je</h1>
    <p>Michelle Mary Anne Riethoven</p>
</div>

<script>

const canvas = document.getElementById("canvas");
const ctx = canvas.getContext("2d");

function resize() {
    canvas.width = window.innerWidth;
    canvas.height = window.innerHeight;
}
resize();
window.addEventListener("resize", resize);

const particles = [];

class Sparkle {

    constructor(x, y, color, speed = 1) {
        this.x = x;
        this.y = y;

        const angle = Math.random() * Math.PI * 2;

        this.dx = Math.cos(angle) * (Math.random() * 5 + speed);
        this.dy = Math.sin(angle) * (Math.random() * 5 + speed);

        this.life = 120;
        this.maxLife = 120;

        this.size = Math.random() * 3 + 2;

        this.color = color;
    }

    update() {
        this.x += this.dx;
        this.y += this.dy;

        this.dx *= 0.985;
        this.dy *= 0.985;

        this.life--;
    }

    draw() {

        const alpha = this.life / this.maxLife;

        ctx.globalAlpha = alpha;

        ctx.beginPath();
        ctx.arc(this.x, this.y, this.size, 0, Math.PI * 2);

        ctx.fillStyle = this.color;
        ctx.fill();

        ctx.shadowBlur = 25;
        ctx.shadowColor = this.color;

        ctx.fill();

        ctx.shadowBlur = 0;
        ctx.globalAlpha = 1;
    }
}

function heartPoint(t) {

    const x = 16 * Math.pow(Math.sin(t), 3);

    const y =
        13 * Math.cos(t)
        - 5 * Math.cos(2 * t)
        - 2 * Math.cos(3 * t)
        - Math.cos(4 * t);

    return {
        x: canvas.width / 2 + x * 15,
        y: canvas.height / 2 - y * 15
    };
}

function burst(x, y) {

    for (let i = 0; i < 70; i++) {

        const t = (i / 80) * Math.PI * 2;

        const hx =
            16 * Math.pow(Math.sin(t), 3);

        const hy =
            13 * Math.cos(t)
            - 5 * Math.cos(2 * t)
            - 2 * Math.cos(3 * t)
            - Math.cos(4 * t);

        const p = new Sparkle(
            x,
            y,
            Math.random() > 0.5
                ? "#ffb6d9"
                : "#9edcff"
        );

        p.dx = hx * 0.15;
        p.dy = -hy * 0.15;

        particles.push(p);
    }
}

let heartProgress = 0;
let finishedHeart = false;

function drawHeartFireworks() {

    if (finishedHeart) return;

    for (let i = 0; i < 12; i++) {

        const p = heartPoint(heartProgress);

        burst(p.x, p.y);

        heartProgress += 0.05;

        if (heartProgress >= Math.PI * 2) {

            finishedHeart = true;

            document
                .getElementById("message")
                .classList.add("show");

            break;
        }
    }
}

function twinkleHeart() {

    if (!finishedHeart) return;

    const t = Math.random() * Math.PI * 2;

    const p = heartPoint(t);

    for (let i = 0; i < 10; i++) {

        particles.push(
            new Sparkle(
                p.x,
                p.y,
                Math.random() > 0.5
                    ? "#ffd1e8"
                    : "#bde8ff",
                0.3
            )
        );
    }
}

setInterval(twinkleHeart, 80);

function animate() {

    ctx.fillStyle = "rgba(4,7,13,0.15)";
    ctx.fillRect(0, 0, canvas.width, canvas.height);

    drawHeartFireworks();

    for (let i = particles.length - 1; i >= 0; i--) {

        particles[i].update();
        particles[i].draw();

        if (particles[i].life <= 0) {
            particles.splice(i, 1);
        }
    }

    requestAnimationFrame(animate);
}

animate();

</script>

</body>
</html>
