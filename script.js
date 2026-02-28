const logoEmployee = document.getElementById('login-trigger-employee');
const loginCardEmployee = document.getElementById('login-card-employee');

const logoStudent = document.getElementById('login-trigger-student');
const loginCardStudent = document.getElementById('login-card-student');

// Load students data
let studentsData = [];

fetch('students.json')
    .then(response => response.json())
    .then(data => {
        studentsData = data;
    })
    .catch(error => {
        console.error('Error loading students data:', error);
    });

// Create animated particles
function createParticles() {
    const particlesContainer = document.getElementById('particles');
    if (!particlesContainer) return;
    
    for (let i = 0; i < 50; i++) {
        const particle = document.createElement('div');
        particle.className = 'particle';
        particle.style.left = Math.random() * 100 + '%';
        particle.style.animationDelay = Math.random() * 15 + 's';
        particle.style.animationDuration = (15 + Math.random() * 10) + 's';
        particlesContainer.appendChild(particle);
    }
}

// Initialize particles on page load
document.addEventListener('DOMContentLoaded', createParticles);

// Add click event listener to the employee logo
logoEmployee.addEventListener('click', () => {
    // Toggle the 'hidden' class with smooth animation
    if (loginCardEmployee.classList.contains('hidden')) {
        loginCardEmployee.classList.remove('hidden');
        logoEmployee.style.display = 'none';
        
        // Close student if open
        if (!loginCardStudent.classList.contains('hidden')) {
            loginCardStudent.classList.add('hidden');
            logoStudent.style.display = 'block';
        }
        
        // Replace student logo with teacher logo
        logoStudent.src = 'teacher-logo.png';
        logoStudent.alt = 'Teacher Login';
        
        // Add entrance animation
        loginCardEmployee.style.animation = 'slideIn 0.5s ease-out';
    } else {
        loginCardEmployee.classList.add('hidden');
        logoEmployee.style.display = 'block';
        
        // Restore student logo
        logoStudent.src = 'student-logo.png';
        logoStudent.alt = 'Student Login';
    }
});

// Add click event listener to the student logo
logoStudent.addEventListener('click', () => {
    // Toggle the 'hidden' class with smooth animation
    if (loginCardStudent.classList.contains('hidden')) {
        loginCardStudent.classList.remove('hidden');
        logoStudent.style.display = 'none';
        
        // Close employee if open
        if (!loginCardEmployee.classList.contains('hidden')) {
            loginCardEmployee.classList.add('hidden');
            logoEmployee.style.display = 'block';
        }
        
        // Replace employee logo with student logo
        logoEmployee.src = 'student-logo.png';
        logoEmployee.alt = 'Student Login';
        
        // Add entrance animation
        loginCardStudent.style.animation = 'slideIn 0.5s ease-out';
    } else {
        loginCardStudent.classList.add('hidden');
        logoStudent.style.display = 'block';
        
        // Restore employee logo
        logoEmployee.src = 'teacher-logo.png';
        logoEmployee.alt = 'Teacher Login';
    }
});

// Add slide-in animation
const style = document.createElement('style');
style.textContent = `
    @keyframes slideIn {
        from {
            opacity: 0;
            transform: translate(-50%, -50%) scale(0.8);
        }
        to {
            opacity: 1;
            transform: translate(-50%, -50%) scale(1);
        }
    }
`;
document.head.appendChild(style);

// Enhanced validation functions with better UX
function validateEmployeeLogin() {
    const username = document.getElementById('emp-username').value.trim();
    const password = document.getElementById('emp-password').value.trim();
    
    if (username === '' || password === '') {
        showNotification('Please enter both username and password for Lecturer login.', 'error');
        return false;
    }
    
    // Demo credentials
    const validCredentials = [
        { username: 'admin', password: 'admin123' },
        { username: 'teacher', password: 'teach123' }
    ];
    
    const isValid = validCredentials.some(cred => cred.username === username && cred.password === password);
    
    if (!isValid) {
        showNotification('Invalid username or password for Lecturer login.', 'error');
        return false;
    }
    
    showNotification('Login successful! Redirecting...', 'success');
    return true;
}

function validateStudentLogin() {
    const username = document.getElementById('stu-username').value.trim();
    const password = document.getElementById('stu-password').value.trim();
    
    if (username === '' || password === '') {
        showNotification('Please enter both username and password for Student login.', 'error');
        return false;
    }
    
    // Check against students database
    const student = studentsData.find(stu => stu.username === username && stu.password === password);
    
    if (!student) {
        showNotification('Invalid username or password for Student login.', 'error');
        return false;
    }
    
    // Store logged in student data in sessionStorage
    sessionStorage.setItem('loggedInStudent', JSON.stringify(student));
    
    showNotification('Login successful! Redirecting...', 'success');
    return true;
}

// Modern notification system
function showNotification(message, type = 'info') {
    // Remove existing notifications
    const existingNotification = document.querySelector('.notification');
    if (existingNotification) {
        existingNotification.remove();
    }
    
    // Create notification element
    const notification = document.createElement('div');
    notification.className = `notification ${type}`;
    notification.textContent = message;
    
    // Add styles
    notification.style.cssText = `
        position: fixed;
        top: 20px;
        right: 20px;
        padding: 15px 20px;
        border-radius: 8px;
        color: white;
        font-weight: 500;
        z-index: 1000;
        transform: translateX(100%);
        transition: transform 0.3s ease;
        max-width: 300px;
        box-shadow: 0 4px 20px rgba(0, 0, 0, 0.15);
    `;
    
    // Set background color based on type
    if (type === 'error') {
        notification.style.background = 'linear-gradient(135deg, #ff6b6b, #ee5a24)';
    } else if (type === 'success') {
        notification.style.background = 'linear-gradient(135deg, #51cf66, #40c057)';
    } else {
        notification.style.background = 'linear-gradient(135deg, #667eea, #764ba2)';
    }
    
    // Add to page
    document.body.appendChild(notification);
    
    // Animate in
    setTimeout(() => {
        notification.style.transform = 'translateX(0)';
    }, 100);
    
    // Remove after 3 seconds
    setTimeout(() => {
        notification.style.transform = 'translateX(100%)';
        setTimeout(() => {
            if (notification.parentNode) {
                notification.remove();
            }
        }, 300);
    }, 3000);
}

// Add input field animations
document.addEventListener('DOMContentLoaded', function() {
    const inputs = document.querySelectorAll('input');
    
    inputs.forEach(input => {
        input.addEventListener('focus', function() {
            this.parentElement.style.transform = 'scale(1.02)';
        });
        
        input.addEventListener('blur', function() {
            this.parentElement.style.transform = 'scale(1)';
        });
    });
});