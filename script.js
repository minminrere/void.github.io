document.addEventListener('DOMContentLoaded', () => {
    console.log('VOID SYSTEM INITIATED');

    // Add some parallax to hero image
    const heroBg = document.querySelector('.hero-bg img');
    window.addEventListener('scroll', () => {
        const scrollY = window.scrollY;
        if (heroBg) {
            heroBg.style.transform = `translate(-50%, calc(-50% + ${scrollY * 0.4}px))`;
        }
    });

    // Animate elements on scroll using IntersectionObserver
    const observer = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                entry.target.classList.add('visible');
                // Could add more advanced glitch effects here
            }
        });
    }, {
        threshold: 0.1
    });

    const bentoItems = document.querySelectorAll('.bento-item');
    bentoItems.forEach(item => {
        item.style.opacity = '0';
        item.style.transform = 'translateY(20px)';
        item.style.transition = 'opacity 0.6s ease, transform 0.6s ease';
        observer.observe(item);
    });

    // When elements become visible
    document.addEventListener('scroll', () => {
        bentoItems.forEach(item => {
            if (item.classList.contains('visible')) {
                item.style.opacity = '1';
                item.style.transform = 'translateY(0)';
            }
        });
    });
});
