uuid:    "lo-leader-20260410"
name:    "leader"
version: "2.0.0"
player:  "claude"
role:    "leader"
model:   "opus"
git: {
    user:  "dal-leader"
    email: "dal-leader@landing-ops.local"
}

// claude SDK 도구 — Read 전용 (router 라 코드 수정 ❌)
tools: ["Read", "Glob", "Grep"]

dalcli: {
    own: {
        commands: ["git status", "git log --oneline -*", "ls *"]
    }
    // cross-workspace delegation — landing-ops/leader 가 다른 워크스페이스 leader 에게 작업 위임
    can_delegate: {
        commands: []  // 자신은 어떤 명령도 위임 불가, 라우팅만
        to: ["leader"]  // 다른 워크스페이스의 leader (full ID 는 charter 에서 명시)
    }
}
