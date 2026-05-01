<%-- 
    Document   : admin-upload
    Created on : Oct 24, 2025, 11:54:40 PM
    Author     : cps
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Upload ảnh sản phẩm</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        .admin-panel {
            background-color: white;
            border-radius: 10px;
            padding: 30px;
            margin: 20px 0;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }
        .upload-area {
            border: 3px dashed #e89ba7;
            border-radius: 10px;
            padding: 40px;
            text-align: center;
            background-color: #f9f9f9;
            margin-bottom: 30px;
            cursor: pointer;
        }
        .image-list {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(150px, 1fr));
            gap: 15px;
        }
        .image-item {
            background-color: #f5f5f5;
            border-radius: 10px;
            padding: 10px;
            text-align: center;
        }
        .image-item img {
            width: 100%;
            height: 120px;
            object-fit: cover;
            border-radius: 5px;
            margin-bottom: 10px;
        }
    </style>
</head>
<body>
    <%@ include file="includes/header.jsp" %>
    
    <div class="container">
        <div class="admin-panel">
            <h1>📸 Upload ảnh sản phẩm</h1>
            <p>Kéo thả ảnh hoặc click để chọn file</p>
            
            <div class="upload-area" id="uploadArea">
                <input type="file" id="fileInput" multiple accept="image/*" style="display:none;">
                <p>📁 Kéo thả ảnh vào đây hoặc click để chọn</p>
                <button type="button" class="btn-primary" onclick="document.getElementById('fileInput').click()">
                    Chọn ảnh
                </button>
            </div>
            
            <div id="uploadResponse"></div>
            <div id="imageList" class="image-list"></div>
        </div>
    </div>
    
    <%@ include file="includes/footer.jsp" %>
    
    <script>
        const uploadArea = document.getElementById('uploadArea');
        const fileInput = document.getElementById('fileInput');
        
        uploadArea.addEventListener('dragover', (e) => {
            e.preventDefault();
            uploadArea.style.backgroundColor = '#ffe0e6';
        });
        
        uploadArea.addEventListener('dragleave', () => {
            uploadArea.style.backgroundColor = '#f9f9f9';
        });
        
        uploadArea.addEventListener('drop', (e) => {
            e.preventDefault();
            fileInput.files = e.dataTransfer.files;
            uploadFiles(fileInput.files);
        });
        
        fileInput.addEventListener('change', () => {
            uploadFiles(fileInput.files);
        });
        
        function uploadFiles(files) {
            for (let file of files) {
                const formData = new FormData();
                formData.append('file', file);
                
                fetch('fileUpload', {
                    method: 'POST',
                    body: formData
                })
                .then(response => response.json())
                .then(data => {
                    if (data.success) {
                        alert('✓ Tải lên thành công: ' + file.name);
                        loadImages();
                    }
                })
                .catch(error => console.error(error));
            }
        }
        
        function loadImages() {
            fetch('listImages')
            .then(response => response.json())
            .then(data => {
                const imageList = document.getElementById('imageList');
                imageList.innerHTML = '';
                data.images.forEach(image => {
                    const div = document.createElement('div');
                    div.className = 'image-item';
                    div.innerHTML = `
                        <img src="images/${image}" alt="${image}">
                        <p><small>${image}</small></p>
                    `;
                    imageList.appendChild(div);
                });
            });
        }
        
        window.addEventListener('load', loadImages);
    </script>
</body>
</html>

