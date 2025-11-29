<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<style>
    /* Style riêng cho khung chứa biểu đồ để nổi bật trên nền xám */
    .chart-wrapper {
        background-color: #fff;
        padding: 20px;
        border: 1px solid #e5e5e5;
        border-radius: 5px;
        box-shadow: 0 1px 2px rgba(0,0,0,0.05);

        /* --- CẬP NHẬT: Căn lề trái 30px --- */
        margin-left: 200px;

        /* Trừ đi 30px chiều rộng để không bị tràn thanh cuộn ngang */
        width: calc(100% - 30px);
    }
    .page-header{
        margin-left: 700px;
    }

    /* Đảm bảo chiều cao biểu đồ hiển thị tốt */
    .chart-box {
        position: relative;
        height: 500px; /* Tăng chiều cao lên chút để dễ nhìn */
        width: 100%;
    }
</style>

<div class="main-content">
    <div class="main-content-inner">



        <div class="page-content">

            <div class="page-header">
                <h1>
                    Biểu đồ thống kê
                    <small>
                        <i class="ace-icon fa fa-angle-double-right"></i>
                        Top 10 sự kiện doanh thu cao nhất
                    </small>
                </h1>
            </div>

            <div class="row">
                <div class="col-xs-12">

                    <div class="chart-wrapper">
                        <div class="chart-box">
                            <canvas id="revenueChart"></canvas>
                        </div>
                    </div>

                </div>
            </div>
        </div>
    </div>
</div>

<script>
    // Khởi tạo mảng dữ liệu
    const labels = [];
    const dataRevenue = [];

    // Đổ dữ liệu từ Server (Java) vào JavaScript
    <c:forEach var="item" items="${statsList}">
    labels.push("ID: " + ${item.eventId}); // Hoặc hiển thị tên nếu DTO có tên
    dataRevenue.push(${item.revenue});
    </c:forEach>

    document.addEventListener("DOMContentLoaded", function() {
        const ctx = document.getElementById('revenueChart').getContext('2d');

        // Kiểm tra nếu không có dữ liệu
        if (labels.length === 0) {
            ctx.font = "16px Arial";
            ctx.fillStyle = "black";
            ctx.textAlign = "center";
            ctx.fillText("Chưa có dữ liệu thống kê để hiển thị", ctx.canvas.width / 2, ctx.canvas.height / 2);
            return;
        }

        // Vẽ biểu đồ
        new Chart(ctx, {
            type: 'bar', // Biểu đồ cột
            data: {
                labels: labels,
                datasets: [{
                    label: 'Tổng Doanh Thu (VNĐ)',
                    data: dataRevenue,
                    backgroundColor: 'rgba(54, 162, 235, 0.6)', // Màu xanh dương nhạt
                    borderColor: 'rgba(54, 162, 235, 1)',       // Viền xanh đậm
                    borderWidth: 1,
                    barPercentage: 0.5, // Độ rộng cột
                    borderRadius: 4     // Bo tròn góc cột
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false, // Quan trọng: Để biểu đồ tự co giãn theo div cha
                plugins: {
                    legend: {
                        position: 'top',
                    },
                    tooltip: {
                        callbacks: {
                            // Format tiền tệ Việt Nam trong tooltip
                            label: function(context) {
                                let label = context.dataset.label || '';
                                if (label) {
                                    label += ': ';
                                }
                                if (context.parsed.y !== null) {
                                    label += new Intl.NumberFormat('vi-VN', {
                                        style: 'currency',
                                        currency: 'VND'
                                    }).format(context.parsed.y);
                                }
                                return label;
                            }
                        }
                    }
                },
                scales: {
                    y: {
                        beginAtZero: true,
                        ticks: {
                            // Format trục tung thành tiền tệ
                            callback: function(value) {
                                return value.toLocaleString('vi-VN') + ' ₫';
                            }
                        }
                    }
                }
            }
        });
    });
</script>