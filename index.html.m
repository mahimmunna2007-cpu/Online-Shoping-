<!DOCTYPE html>
<html lang="bn">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>আমাদের অনলাইন দোকান</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', sans-serif; }
        body { background-color: #f4f6f9; color: #333; padding-bottom: 50px; }
        nav { background: #2c3e50; padding: 1rem; text-align: center; display: flex; justify-content: center; gap: 15px; }
        nav button { background: #34495e; color: white; border: none; padding: 0.5rem 1.5rem; font-size: 1rem; border-radius: 4px; cursor: pointer; font-weight: bold; }
     ve { background: #e74c3c; }
        header { background-color: #2c3e50; color: white; text-align: center; padding: 2rem 1rem; border-top: 1px solid #34495e; }
        .container { max-width: 1200px; margin: 2rem auto; padding: 0 1rem; }
        .page { display: none; }
        .page.active { display: block; }
        .product-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(280px, 1fr)); gap: 2rem; margin-bottom: 4rem; }
        .product-card { background: white; border-radius: 8px; overflow: hidden; box-shadow: 0 4px 6px rgba(0,0,0,0.1); display: flex; flex-direction: column; }
        .product-image { width: 100%; height: 220px; object-fit: cover; background-color: #ddd; }
        .product-info { padding: 1.5rem; flex-grow: 1; display: flex; flex-direction: column; justify-content: space-between; }
        .product-title { font-size: 1.3rem; color: #2c3e50; margin-bottom: 0.5rem; }
        .product-price { font-size: 1.4rem; font-weight: bold; color: #e74c3c; margin-bottom: 1rem; }
        .select-btn { background-color: #3498db; color: white; border: none; padding: 0.8rem; border-radius: 5px; font-weight: bold; width: 100%; cursor: pointer; }
        .order-section { background: white; max-width: 600px; margin: 0 auto; padding: 2rem; border-radius: 8px; box-shadow: 0 4px 15px rgba(0,0,0,0.1); }
        .order-section h2 { text-align: center; color: #2c3e50; margin-bottom: 1.5rem; }
        .form-group { margin-bottom: 1.2rem; }
        .form-group label { display: block; margin-bottom: 0.5rem; font-weight: bold; }
        .form-group input, .form-group textarea { width: 100%; padding: 0.8rem; border: 1px solid #ccc; border-radius: 5px; font-size: 1rem; }
        .submit-btn { background-color: #2ecc71; color: white; border: none; width: 100%; padding: 1rem; font-size: 1.2rem; font-weight: bold; border-radius: 5px; cursor: pointer; }
        .dashboard-card { background: white; padding: 2rem; border-radius: 8px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); }
        table { width: 100%; border-collapse: collapse; margin-top: 1rem; background: white; }
        th, td { border: 1px solid #ddd; padding: 12px; text-align: left; }
        th { background-color: #f2f2f2; color: #2c3e50; }
        .status-badge { padding: 4px 8px; border-radius: 4px; font-weight: bold; font-size: 0.85rem; }
        .status-pending { background: #ffeaa7; color: #d63031; }
        .status-complete { background: #badc58; color: #6ab04c; }
        .action-btn { padding: 5px 10px; border: none; border-radius: 3px; cursor: pointer; font-weight: bold; margin-right: 5px; color: white; }
        .done-btn { background: #2ecc71; }
        .delete-btn { background: #e74c3c; }
    </style>
</head>
<body>

    <nav>
        <button id="btn-shop" class="active" onclick="switchPage('shop')">🛒 কাস্টমার দোকান</button>
        <button id="btn-admin" onclick="switchPage('admin')">🔒 অ্যাডমিন ড্যাশবোর্ড</button>
    </nav>

    <!-- ১. কাস্টমার শপ পেজ -->
    <div id="page-shop" class="page active">
        <header>
            <h1>আমাদের অনলাইন শপ</h1>
            <p>পণ্য পছন্দ করে অর্ডার করুন</p>
        </header>
        <div class="container">
            <div class="product-grid">
                <div class="product-card">
                    <img src="https://watchsensebd.com/images/products/3ibw7tqam1p2apw2/WhatsApp-Image-2023-12-11-at-19.53.23_b4c29476.webp" class="product-image">
                    <div class="product-info">
                        <div><h2 class="product-title">প্রিমিয়াম টি-শার্ট</h2></div>
                        <div>
                            <div class="product-price">৳ ৫০০</div>
                            <button class="select-btn" onclick="selectProduct('প্রিমিয়াম টি-শার্ট', '৳ ৫০০')">এটি কিনব</button>
                        </div>
                    </div>
                </div>
                <div class="product-card">
                    <img src="https://via.placeholder.com/300x220?text=Smart+Wat" class="product-image">
                    <div class="product-info">
                        <div><h2 class="product-title">স্মার্ট ওয়াচ</h2></div>
                        <div>
                            <div class="product-price">৳ ১,৫০০</div>
                            <button class="select-btn" onclick="selectProduct('স্মার্ট ওয়াচ', '৳ ১,৫০০')">এটি কিনব</button>
                        </div>
                    </div>
                </div>
            </div>

            <div class="order-section" id="order-form-section">
                <h2>অর্ডার ফরম</h2>
                <form id="orderForm" onsubmit="saveOrder(event)">
                    <div class="form-group"><label>পণ্য:</label><input type="text" id="selected_product" readonly required style="background-color: #eee;"></div>
                    <div class="form-group"><label>দাম:</label><input type="text" id="product_price" readonly style="background-color: #eee;"></div>
                    <div class="form-group"><label>আপনার নাম:</label><input type="text" id="name" required></div>
                    <div class="form-group"><label>মোবাইল নাম্বার:</label><input type="tel" id="phone" required></div>
                    <div class="form-group"><label>ঠিকানা:</label><textarea id="address" rows="2" required></textarea></div>
                    <button type="submit" id="submitBtn" class="submit-btn">অর্ডার নিশ্চিত করুন</button>
                </form>
            </div>
        </div>
    </div>

    <!-- ২. অ্যাডমিন ড্যাশবোর্ড পেজ -->
    <div id="page-admin" class="page">
        <header>
            <h1>অ্যাডমিন প্যানেল</h1>
            <p>লাইভ কাস্টমার অর্ডার ট্র্যাকিং</p>
        </header>
        <div class="container">
            <div class="dashboard-card">
                <h2>অর্ডার তালিকা</h2>
                <div style="overflow-x: auto;">
                    <table>
                        <thead>
                            <tr><th>পণ্য</th><th>দাম</th><th>নাম</th><th>ফোন</th><th>ঠিকানা</th><th>স্ট্যাটাস</th><th>অ্যাকশন</th></tr>
                        </thead>
                        <tbody id="orderTableBody"></tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <script>
        // ⚠️ আপনার জন্য একটি ইউনিক ফ্রি ডাটাবেজ লিংক তৈরি করে দেওয়া হয়েছে
        const dbUrl = "https://kvdb.io/MN8Sg6qVp6wY6pZg6qVp6w/orders"; 

        function switchPage(pageName) {
            document.querySelectorAll('.page').forEach(page => page.classList.remove('active'));
            document.querySelectorAll('nav button').forEach(btn => btn.classList.remove('active'));
            if(pageName === 'shop') {
                document.getElementById('page-shop').classList.add('active');
                document.getElementById('btn-shop').classList.add('active');
            } else {
                document.getElementById('page-admin').classList.add('active');
                document.getElementById('btn-admin').classList.add('active');
                renderAdminTable();
            }
        }

        function selectProduct(name, price) {
            document.getElementById('selected_product').value = name;
            document.getElementById('product_price').value = price;
            document.getElementById('order-form-section').scrollIntoView({ behavior: 'smooth' });
        }

        async function getOrders() {
            try {
                let response = await fetch(dbUrl);
                if (response.status === 404) return [];
                return await response.json();
            } catch (e) { return []; }
        }

        async function saveOrder(event) {
            event.preventDefault();
            const btn = document.getElementById('submitBtn');
            btn.disabled = true; btn.innerText = "অর্ডার হচ্ছে...";

            const newOrder = {
                id: Date.now(),
                product: document.getElementById('selected_product').value,
                price: document.getElementById('product_price').value,
                name: document.getElementById('name').value,
                phone: document.getElementById('phone').value,
                address: document.getElementById('address').value,
                status: 'Pending'
            };

            let orders = await getOrders();
            orders.push(newOrder);

            await fetch(dbUrl, { method: 'POST', body: JSON.stringify(orders) });
            alert('আপনার অর্ডারটি সফলভাবে "Pending" হিসেবে জমা হয়েছে!');
            document.getElementById('orderForm').reset();
            btn.disabled = false; btn.innerText = "অর্ডার নিশ্চিত করুন";
        }

        async function renderAdminTable() {
            const tbody = document.getElementById('orderTableBody');
            tbody.innerHTML = '<tr><td colspan="7" style="text-align:center;">অর্ডার লোড হচ্ছে...</td></tr>';
            let orders = await getOrders();
            tbody.innerHTML = '';

            if(orders.length === 0) {
                tbody.innerHTML = `<tr><td colspan="7" style="text-align:center;">এখনো কোনো অর্ডার আসেনি!</td></tr>`;
                return;
            }

            orders.forEach(order => {
                const tr = document.createElement('tr');
                const statusClass = order.status === 'Pending' ? 'status-pending' : 'status-complete';
                tr.innerHTML = `
                    <td>${order.product}</td><td>${order.price}</td><td>${order.name}</td>
                    <td>${order.phone}</td><td>${order.address}</td>
                    <td><span class="status-badge ${statusClass}">${order.status}</span></td>
                    <td>
                        ${order.status === 'Pending' ? `<button class="action-btn done-btn" onclick="completeOrder(${order.id})">✔ ডেলিভারড</button>` : ''}
                        <button class="action-btn delete-btn" onclick="deleteOrder(${order.id})">🗑 ডিলিট</button>
                    </td>`;
                tbody.appendChild(tr);
            });
        }

        async function completeOrder(orderId) {
            let orders = await getOrders();
            orders = orders.map(o => { if(o.id === orderId) o.status = 'Complete'; return o; });
            await fetch(dbUrl, { method: 'POST', body: JSON.stringify(orders) });
            renderAdminTable();
        }

        async function deleteOrder(orderId) {
            if(confirm('অর্ডারটি মুছে ফেলবেন?')) {
                let orders = await getOrders();
                orders = orders.filter(o => o.id !== orderId);
                await fetch(dbUrl, { method: 'POST', body: JSON.stringify(orders) });
                renderAdminTable();
            }
        }
    </script>
</body>
</html>
