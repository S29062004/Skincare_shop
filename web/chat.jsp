<%-- 
    Document   : chat
    Created on : Nov 4, 2025, 3:16:18 PM
    Author     : cps
--%>

<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="model.User" %>
<%
    User curUser = (User) session.getAttribute("user");
    if (curUser == null) { 
        response.sendRedirect("login.jsp"); 
        return;
    }
    int adminId = 4;
    int otherId;
    if ("admin".equals(curUser.getRole())) {
        String param = request.getParameter("uid");
        if (param == null) {
            out.println("<p style='color:red'>Bạn phải chọn khách hàng để chat (ví dụ: chat.jsp?uid=USERID).</p>");
            return;
        }
        otherId = Integer.parseInt(param);
    } else {
        otherId = adminId;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Chat hỗ trợ</title>
    <link href="https://fonts.googleapis.com/css?family=Quicksand:500,400&display=swap" rel="stylesheet">
    <style>
        body { background: #fff0f6; font-family: 'Quicksand', Arial, sans-serif; margin: 0;}
        .chatbox { max-width: 530px; margin:45px auto; border-radius:28px; box-shadow:0 12px 44px #ffc3d233;
                   background: #fff; padding: 0 0 26px 0;}
        h2 { color:#f76585; text-align:center; margin-top:28px; font-size:1.25rem; letter-spacing: 1px;}
        .textbox-group { height:370px; overflow-y:auto; border-radius:22px 22px 0 0;
                 background:linear-gradient(115deg,#fde3f0 45%,#fff0f6 100%); padding:20px 26px 5px;}
        .msgrow { margin: 16px 0; display: flex; animation: fadeIn 0.4s ease;}
        .bubble { border-radius: 18px 18px 18px 16px; padding:12px 20px; max-width: 72%;
                  font-size:1.05rem; word-break: break-word; line-height: 1.6;}
        .bubble.self { background: #f6728d; color: #fff; margin-left: auto; }
        .bubble.other { background: #fff; color:#252525; border:1.5px solid #f6728d36;}
        .meta { font-size:13px; color:#b78baa; margin:0 8px; margin-top:5px;}
        .msg-input-bar { display:flex; gap:13px; padding:23px 20px 0 22px; }
        .msg-input-bar textarea { width: 100%; border-radius: 11px; border:none;
             background: #fde6ef; min-height: 38px; resize: none; font-size:16px; padding:10px 15px;
             font-family:'Quicksand'; box-shadow:0 2px 8px #ffcae633;}
        .msg-input-bar button { border-radius: 11px; border: none; padding: 12px 38px; font-size: 1.04rem;
            background: linear-gradient(90deg,#ff82ac,#ff46a1 78%); color: #fff; font-weight: 700; cursor: pointer; }
        .msg-input-bar button:hover { background: linear-gradient(90deg,#ff46a1 60%,#ff82ac 100%);}
        @keyframes fadeIn {0%{transform:translateY(40px);opacity:0;}100%{transform:translateY(0);opacity:1;}}
        ::-webkit-input-placeholder { color: #d6a5bc; }
        :-moz-placeholder { color: #d6a5bc; }
        ::-moz-placeholder { color: #d6a5bc; }
        :-ms-input-placeholder { color: #d6a5bc; }
        .msg-input-bar textarea:focus { outline:2px solid #f6728d22; background: #fce2eb;}
    </style>
</head>
<body>
    <div class="chatbox">
        <h2>Trò chuyện trực tuyến</h2>
        <div class="textbox-group" id="chat-content"></div>
        <form id="chatForm" onsubmit="return sendMsg();" autocomplete="off" class="msg-input-bar">
            <input type="hidden" name="sender" value="<%= curUser.getUserId() %>">
            <input type="hidden" name="receiver" value="<%= otherId %>">
            <textarea required name="msg_text" id="msgBox" rows="1" placeholder="Nhập nội dung..."></textarea>
            <button type="submit">Gửi</button>
        </form>
    </div>
    <script>
        var uid1 = <%= curUser.getUserId() %>;
        var uid2 = <%= otherId %>;
        const chatContent = document.getElementById('chat-content');
let lastContent = '';

function renderChat() {
    fetch('chat?uid1='+uid1+'&uid2='+uid2)
    .then(r => r.json())
    .then(arr => {
        // Tạo bản sao nội dung mới sẽ render
        var content = '';
        arr.forEach(function(m) {
            var myself = (m.sender == uid1) ? 'self' : 'other';
            content += "<div class='msgrow'><div class='bubble "+myself+"'>"
                    + m.msg.replace(/\n/g, '<br>') +
                     "</div></div><div class='meta' style='text-align:"+(myself==='self'?'right':'left')+"'>"
                    + (new Date(m.date).toLocaleString()) +
                     "</div>";
        });
        // Chỉ render lại nếu nội dung thay đổi
        if(content !== lastContent) {
            chatContent.innerHTML = content || "<span style='color:#bbb'>Chưa có tin nhắn...</span>";
            chatContent.scrollTop = chatContent.scrollHeight;
            lastContent = content;
        }
    });
}


        function sendMsg() {
            var text = document.getElementById('msgBox').value.trim();
            if(text === '') return false; 
            var params = new URLSearchParams();
            params.append('sender', document.querySelector('[name="sender"]').value);
            params.append('receiver', document.querySelector('[name="receiver"]').value);
            params.append('msg_text', text);

            fetch('chat', { method: 'POST', body: params })
            .then(r => r.json())
            .then(res => {
                if(res.status !== 'ok') alert('Lỗi gửi tin: ' + (res.reason || 'Unknown error'));
                document.getElementById('msgBox').value = '';
                renderChat();
            });

            return false;
        }

        renderChat();
        setInterval(renderChat, 1300);
    </script>
</body>
</html>










