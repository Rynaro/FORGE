#!/usr/bin/env bats
# The installed receiver is a prompt. Exercise its shipped constraints and templates.

setup() {
  cd "$BATS_TEST_DIRNAME/.."
}

@test "ignis retains FORGE and its declared skill set" {
  jq -e '.name == "ignis" and .methodology == "FORGE"' manifest.json
  grep -Fx 'name: ignis' PERSONA.md
  grep -Fx 'methodology: FORGE' PERSONA.md
  for skill in $(jq -r '.skills | keys[]' manifest.json); do
    grep -Fx "name: ignis-$skill" "skills/$skill/SKILL.md"
    grep -F 'methodology: FORGE' "skills/$skill/SKILL.md"
  done
}

@test "each sender profile accepts the previous and current IDs only" {
  jq -e '.allOf[1].properties.eidolon.enum == ["ignis","forge"]' schemas/reasoning-report-profile.v2.json
  jq -e '.allOf[1].properties.eidolon.const == "forge"' schemas/reasoning-report-profile.v1.json
}

@test "Ignis emits a FORGE verdict and retains the checker requirement" {
  jq -e '.from.eidolon == "ignis" and (.ise.provenance.methodology_version | startswith("forge-"))' schemas/reasoning-report.envelope.json
  jq -e '.allOf[1].properties.requires_checker | .type == "boolean" and .default == false' schemas/reasoning-report-profile.v2.json
}
