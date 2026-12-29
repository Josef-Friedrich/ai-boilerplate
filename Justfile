skill_dir := ".github/skills"
user_skill_dir := env("HOME") + "/.copilot/skills"

install-skill:
    mkdir -p "{{user_skill_dir}}/commit-free-form" "{{user_skill_dir}}/prepare-release"
    cp "{{skill_dir}}/commit-free-form/SKILL.md" "{{user_skill_dir}}/commit-free-form/SKILL.md"
    cp "{{skill_dir}}/prepare-release/SKILL.md" "{{user_skill_dir}}/prepare-release/SKILL.md"
