uuid:    "lo-deployer-20260402"
name:    "deployer"
version: "1.0.0"
player:  "claude"
role:    "member"
model:   "sonnet"
skills:  ["skills/git-workflow", "skills/landing-content", "skills/pre-flight", "skills/history-hygiene"]
workspace: "shared"
git: {
    user:  "dal-deployer"
    email: "dal-deployer@landing-ops.local"
    github_token: "env:GITHUB_TOKEN"
}
