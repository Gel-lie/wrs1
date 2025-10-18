<?php
require_once '../includes/functions.php';

// Check if user is logged in and is a customer
if (!isLoggedIn() || !hasRole('customer')) {
    header("Location: /login.php");
    exit();
}

require_once '../includes/db.php';

// Get user's information
$user = getUserInfo($_SESSION['user_id']);

// Get branch admin
$stmt = $conn->prepare("
    SELECT user_id, name 
    FROM users 
    WHERE role = 'branch_admin' 
    AND branch_id = ? 
    AND status = 'active'
");
$stmt->bind_param("i", $user['branch_id']);
$stmt->execute();
$branch_admin = $stmt->get_result()->fetch_assoc();

// Process new message
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['message'])) {
    $message = sanitize($_POST['message']);
    
    if (!empty($message)) {
        $stmt = $conn->prepare("
            INSERT INTO messages (sender_id, receiver_id, message_text)
            VALUES (?, ?, ?)
        ");
        $stmt->bind_param("iis", $_SESSION['user_id'], $branch_admin['user_id'], $message);
        
        if ($stmt->execute()) {
            // Redirect to prevent form resubmission
            header("Location: " . $_SERVER['PHP_SELF']);
            exit();
        }
    }
}

// Get chat history
$stmt = $conn->prepare("
    SELECT m.*, 
           s.name as sender_name,
           r.name as receiver_name
    FROM messages m
    JOIN users s ON m.sender_id = s.user_id
    JOIN users r ON m.receiver_id = r.user_id
    WHERE (m.sender_id = ? AND m.receiver_id = ?)
    OR (m.sender_id = ? AND m.receiver_id = ?)
    ORDER BY m.timestamp DESC
    LIMIT 50
");
$stmt->bind_param("iiii", 
    $_SESSION['user_id'], $branch_admin['user_id'],
    $branch_admin['user_id'], $_SESSION['user_id']
);
$stmt->execute();
$messages = array_reverse($stmt->get_result()->fetch_all(MYSQLI_ASSOC));

// Mark messages as read
$stmt = $conn->prepare("
    UPDATE messages 
    SET is_read = 1 
    WHERE receiver_id = ? 
    AND sender_id = ?
");
$stmt->bind_param("ii", $_SESSION['user_id'], $branch_admin['user_id']);
$stmt->execute();

require_once '../includes/header.php';
?>

<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card">
                <div class="card-header bg-primary text-white">
                    <h5 class="mb-0">
                        Chat with Branch Admin
                        <small class="d-block"><?php echo htmlspecialchars($branch_admin['name']); ?></small>
                    </h5>
                </div>
                
                <div class="card-body">
                    <!-- Chat Messages -->
                    <div class="chat-messages mb-4" style="height: 400px; overflow-y: auto;">
                        <?php if (empty($messages)): ?>
                            <p class="text-muted text-center">No messages yet. Start the conversation!</p>
                        <?php else: ?>
                            <?php foreach ($messages as $message): ?>
                                <div class="message mb-3 <?php echo $message['sender_id'] === $_SESSION['user_id'] ? 'text-end' : ''; ?>">
                                    <div class="message-content d-inline-block p-2 rounded 
                                                <?php echo $message['sender_id'] === $_SESSION['user_id'] ? 
                                                    'bg-primary text-white' : 'bg-light'; ?>"
                                         style="max-width: 75%;">
                                        <div class="message-text">
                                            <?php echo nl2br(htmlspecialchars($message['message_text'])); ?>
                                        </div>
                                        <small class="message-time d-block text-<?php 
                                            echo $message['sender_id'] === $_SESSION['user_id'] ? 'light' : 'muted'; 
                                        ?>">
                                            <?php echo date('M d, Y h:i A', strtotime($message['timestamp'])); ?>
                                        </small>
                                    </div>
                                </div>
                            <?php endforeach; ?>
                        <?php endif; ?>
                    </div>
                    
                    <!-- Message Form -->
                    <form method="POST" class="message-form">
                        <div class="input-group">
                            <textarea class="form-control" 
                                      name="message" 
                                      placeholder="Type your message..." 
                                      rows="2"
                                      required></textarea>
                            <button type="submit" class="btn btn-primary">
                                <i class="fas fa-paper-plane"></i> Send
                            </button>
                        </div>
                    </form>
                </div>
            </div>
            
            <!-- Chat Guidelines -->
            <div class="card mt-4">
                <div class="card-body">
                    <h5 class="card-title">Chat Guidelines</h5>
                    <ul class="mb-0">
                        <li>Keep conversations professional and respectful</li>
                        <li>Response time may vary during non-business hours</li>
                        <li>For urgent matters, please contact us directly</li>
                        <li>Do not share sensitive personal information</li>
                    </ul>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
document.addEventListener('DOMContentLoaded', function() {
    // Scroll to bottom of chat
    const chatMessages = document.querySelector('.chat-messages');
    chatMessages.scrollTop = chatMessages.scrollHeight;
    
    // Auto-resize textarea
    const textarea = document.querySelector('textarea');
    textarea.addEventListener('input', function() {
        this.style.height = 'auto';
        this.style.height = (this.scrollHeight) + 'px';
    });
    
    // Auto-refresh chat (every 30 seconds)
    setInterval(function() {
        location.reload();
    }, 30000);
});
</script>

<style>
.chat-messages {
    scrollbar-width: thin;
    scrollbar-color: rgba(0, 0, 0, 0.2) transparent;
}
.chat-messages::-webkit-scrollbar {
    width: 6px;
}
.chat-messages::-webkit-scrollbar-track {
    background: transparent;
}
.chat-messages::-webkit-scrollbar-thumb {
    background-color: rgba(0, 0, 0, 0.2);
    border-radius: 3px;
}
.message-content {
    box-shadow: 0 1px 2px rgba(0, 0, 0, 0.1);
}
textarea {
    resize: none;
    overflow: hidden;
}
</style>

<?php require_once '../includes/footer.php'; ?> 