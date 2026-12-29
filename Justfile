skill_dir := ".github/skills/commit-free-form"
user_skill_dir := env("HOME") + "/.copilot/skills/commit-free-form"

install-skill:
    mkdir -p "{{user_skill_dir}}"
    cp "{{skill_dir}}/SKILL.md" "{{user_skill_dir}}/SKILL.md"
