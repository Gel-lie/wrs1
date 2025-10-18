<?php
require_once '../includes/functions.php';

// Check if user is logged in and is a branch admin
if (!isLoggedIn() || !hasRole('branch_admin')) {
    header("Location: /login.php");
    exit();
}

require_once '../includes/db.php';

// Get admin's information
$admin = getUserInfo($_SESSION['user_id']);
$branch_id = $admin['branch_id'];

// Get today's statistics
$today = date('Y-m-d');

// Get pending orders count
$stmt = $conn->prepare("
    SELECT COUNT(*) as count 
    FROM orders 
    WHERE branch_id = ? 
    AND status = 'pending'
    AND DATE(order_date) = ?
");
$stmt->bind_param("is", $branch_id, $today);
$stmt->execute();
$pending_orders = $stmt->get_result()->fetch_assoc()['count'];

// Get today's completed orders
$stmt = $conn->prepare("
    SELECT COUNT(*) as count 
    FROM orders 
    WHERE branch_id = ? 
    AND status = 'delivered' 
    AND DATE(order_date) = ?
");
$stmt->bind_param("is", $branch_id, $today);
$stmt->execute();
$completed_orders = $stmt->get_result()->fetch_assoc()['count'];

// Get today's revenue
$stmt = $conn->prepare("
    SELECT COALESCE(SUM(total_amount), 0) as revenue 
    FROM orders 
    WHERE branch_id = ? 
    AND status = 'delivered' 
    AND DATE(order_date) = ?
");
$stmt->bind_param("is", $branch_id, $today);
$stmt->execute();
$today_revenue = $stmt->get_result()->fetch_assoc()['revenue'];

// Get recent orders with customer details
$stmt = $conn->prepare("
    SELECT 
        o.order_id,
        o.order_date,
        o.delivery_date,
        o.total_amount,
        o.status,
        o.notes,
        u.name as customer_name,
        u.contact_number,
        b.barangay_name,
        GROUP_CONCAT(
            CONCAT(
                od.quantity,
                'x ',
                p.product_name,
                ' (₱',
                FORMAT(od.price, 2),
                ')'
            ) SEPARATOR '<br>'
        ) as items
    FROM orders o
    JOIN users u ON o.customer_id = u.user_id
    LEFT JOIN barangays b ON u.barangay_id = b.barangay_id
    JOIN order_details od ON o.order_id = od.order_id
    JOIN products p ON od.product_id = p.product_id
    WHERE o.branch_id = ?
    GROUP BY o.order_id
    ORDER BY 
        CASE o.status
            WHEN 'pending' THEN 1
            WHEN 'processing' THEN 2
            WHEN 'delivered' THEN 3
            WHEN 'cancelled' THEN 4
        END,
        o.order_date DESC
    LIMIT 10
");
$stmt->bind_param("i", $branch_id);
$stmt->execute();
$recent_orders = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);

// Get low stock products
$stmt = $conn->prepare("
    SELECT 
        p.product_name,
        i.quantity,
        i.low_stock_threshold
    FROM inventory i
    JOIN products p ON i.product_id = p.product_id
    WHERE i.branch_id = ?
    AND i.quantity <= i.low_stock_threshold
    ORDER BY i.quantity ASC
");
$stmt->bind_param("i", $branch_id);
$stmt->execute();
$low_stock = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);

require_once '../includes/header.php';
?>

<div class="container py-4">
    <!-- Welcome Section -->
    <div class="row mb-4">
        <div class="col-md-8">
            <h1 class="h3">Welcome, <?php echo htmlspecialchars($admin['name'] ?? ''); ?>!</h1>
            <p class="text-muted">Branch: <?php echo htmlspecialchars($admin['branch_name'] ?? ''); ?></p>
        </div>
        <div class="col-md-4 text-md-end">
            <a href="inventory.php" class="btn btn-primary">
                <i class="fas fa-box"></i> Manage Inventory
            </a>
        </div>
    </div>

    <!-- Statistics Cards -->
    <div class="row mb-4">
        <div class="col-md-4 col-sm-6 mb-3">
            <div class="card bg-primary text-white h-100">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <h6 class="text-uppercase mb-1">Pending Orders</h6>
                            <h2 class="mb-0"><?php echo $pending_orders; ?></h2>
                        </div>
                        <i class="fas fa-clock fa-2x opacity-50"></i>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-4 col-sm-6 mb-3">
            <div class="card bg-success text-white h-100">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <h6 class="text-uppercase mb-1">Completed Today</h6>
                            <h2 class="mb-0"><?php echo $completed_orders; ?></h2>
                        </div>
                        <i class="fas fa-check-circle fa-2x opacity-50"></i>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-4 col-sm-6 mb-3">
            <div class="card bg-info text-white h-100">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <h6 class="text-uppercase mb-1">Today's Revenue</h6>
                            <h2 class="mb-0">₱<?php echo number_format($today_revenue, 2); ?></h2>
                        </div>
                        <i class="fas fa-peso-sign fa-2x opacity-50"></i>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <div class="row">
        <!-- Recent Orders -->
        <div class="col-md-8 mb-4">
            <div class="card">
                <div class="card-header bg-white">
                    <h5 class="card-title mb-0">Recent Orders</h5>
                </div>
                <div class="card-body">
                    <?php if (empty($recent_orders)): ?>
                        <p class="text-muted mb-0">No recent orders found.</p>
                    <?php else: ?>
                        <div class="table-responsive">
                            <table class="table table-hover">
                                <thead>
                                    <tr>
                                        <th>Order ID</th>
                                        <th>Customer</th>
                                        <th>Items</th>
                                        <th>Delivery Info</th>
                                        <th>Amount</th>
                                        <th>Status</th>
                                        <th>Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <?php foreach ($recent_orders as $order): ?>
                                        <tr>
                                            <td>#<?php echo $order['order_id']; ?></td>
                                            <td>
                                                <strong><?php echo htmlspecialchars($order['customer_name'] ?? ''); ?></strong><br>
                                                <small class="text-muted">
                                                    <?php echo htmlspecialchars($order['contact_number'] ?? 'No contact'); ?><br>
                                                    <?php echo htmlspecialchars($order['barangay_name'] ?? 'No barangay'); ?>
                                                </small>
                                            </td>
                                            <td><?php echo $order['items']; ?></td>
                                            <td>
                                                <strong>Order:</strong> <?php echo date('M j, Y g:i A', strtotime($order['order_date'])); ?><br>
                                                <strong>Delivery:</strong> <?php echo date('M j, Y g:i A', strtotime($order['delivery_date'])); ?>
                                            </td>
                                            <td>₱<?php echo number_format($order['total_amount'], 2); ?></td>
                                            <td>
                                                <?php
                                                $status_class = [
                                                    'pending' => 'warning',
                                                    'processing' => 'info',
                                                    'delivered' => 'success',
                                                    'cancelled' => 'danger'
                                                ][$order['status']] ?? 'secondary';
                                                ?>
                                                <span class="badge bg-<?php echo $status_class; ?>">
                                                    <?php echo ucfirst($order['status']); ?>
                                                </span>
                                            </td>
                                            <td>
                                                <a href="orders.php?id=<?php echo $order['order_id']; ?>" 
                                                   class="btn btn-sm btn-primary">
                                                    <i class="fas fa-eye"></i>
                                                </a>
                                            </td>
                                        </tr>
                                    <?php endforeach; ?>
                                </tbody>
                            </table>
                        </div>
                    <?php endif; ?>
                </div>
            </div>
        </div>

        <!-- Low Stock Alert -->
        <div class="col-md-4 mb-4">
            <div class="card">
                <div class="card-header bg-white">
                    <h5 class="card-title mb-0">Low Stock Alert</h5>
                </div>
                <div class="card-body">
                    <?php if (empty($low_stock)): ?>
                        <p class="text-muted mb-0">All products are well stocked.</p>
                    <?php else: ?>
                        <div class="list-group list-group-flush">
                            <?php foreach ($low_stock as $product): ?>
                                <div class="list-group-item">
                                    <div class="d-flex justify-content-between align-items-center">
                                        <div>
                                            <h6 class="mb-1"><?php echo htmlspecialchars($product['product_name']); ?></h6>
                                            <small class="text-muted">
                                                Threshold: <?php echo $product['low_stock_threshold']; ?> units
                                            </small>
                                        </div>
                                        <span class="badge bg-danger">
                                            <?php echo $product['quantity']; ?> left
                                        </span>
                                    </div>
                                </div>
                            <?php endforeach; ?>
                        </div>
                    <?php endif; ?>
                </div>
            </div>
        </div>
    </div>
</div>

<?php require_once '../includes/footer.php'; ?> 