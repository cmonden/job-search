#!/usr/bin/env bash
set -euo pipefail

FIRST_NAME="${1:-First}"
LAST_NAME="${2:-Last}"

ROOT="job-search"

# Roles + tracks you mentioned (edit freely)
LEVELS=("director" "senior-director" "vp")
TRACKS=("data-engineering" "data-platform")

echo "Creating folder structure under ./${ROOT} ..."
mkdir -p "${ROOT}"

# Top-level
mkdir -p "${ROOT}/00_master"
mkdir -p "${ROOT}/01_targets"
mkdir -p "${ROOT}/02_company_applications"
mkdir -p "${ROOT}/03_snippets"
mkdir -p "${ROOT}/04_recruiter-pack"
mkdir -p "${ROOT}/05_tracking"

# Master docs (source-of-truth)
touch "${ROOT}/00_master/resume_master.md"
touch "${ROOT}/00_master/cover_master.md"

# Snippets
touch "${ROOT}/03_snippets/impact-bullets.md"
touch "${ROOT}/03_snippets/leadership-stories.md"
touch "${ROOT}/03_snippets/metrics-library.md"
touch "${ROOT}/03_snippets/tech-keywords.md"
touch "${ROOT}/03_snippets/project-summaries.md"

# Recruiter pack
touch "${ROOT}/04_recruiter-pack/linkedin-about.md"
touch "${ROOT}/04_recruiter-pack/executive-summary.md"
touch "${ROOT}/04_recruiter-pack/bio_short.md"
touch "${ROOT}/04_recruiter-pack/bio_long.md"

# Tracking
touch "${ROOT}/05_tracking/applications.csv"
touch "${ROOT}/05_tracking/networking.csv"

# Targets (variants library)
for lvl in "${LEVELS[@]}"; do
  for trk in "${TRACKS[@]}"; do
    base="${ROOT}/01_targets/${lvl}/${trk}"
    mkdir -p "${base}/resume" "${base}/cover" "${base}/notes"

    # Standardized filenames
    RESUME_BASENAME="${FIRST_NAME}_${LAST_NAME}_${lvl}_${trk//-/_}_Resume"
    COVER_BASENAME="${FIRST_NAME}_${LAST_NAME}_${lvl}_${trk//-/_}_CoverLetter"

    # Use markdown as source; export docx/pdf as needed (often ignored by git)
    touch "${base}/resume/${RESUME_BASENAME}.md"
    touch "${base}/cover/${COVER_BASENAME}.md"

    # Notes scaffolding
    cat > "${base}/notes/tailoring_notes.md" <<EOF
# Tailoring Notes (${lvl} / ${trk})

## Role positioning
- Target scope (org size, budget, platform scale):
- Leadership emphasis (people, cross-functional, exec comms):
- Operating model (central platform vs federated, product vs project):

## Keyword alignment
- Must-have keywords from JD:
- Nice-to-have keywords:
- Gaps to address honestly:

## Proof points to emphasize
- Migration / modernization:
- Reliability / cost / performance:
- Security / governance / compliance:
- Team growth / org design:
EOF

    cat > "${base}/notes/jd_excerpt.md" <<EOF
# JD Excerpt (copy/paste key requirements)

## Responsibilities
- ...

## Requirements
- ...

## Keywords / Tools / Domains
- ...
EOF
  done
done

# README
cat > "${ROOT}/README.md" <<'EOF'
# Job Search Repo

## Structure
- 00_master: canonical resume + cover source (edit here first)
- 01_targets: role/track variants (Director / Sr Director / VP)
- 02_company_applications: immutable snapshots of what was sent (recommended: NOT in git)
- 03_snippets: reusable bullets/stories/keywords
- 04_recruiter-pack: linkedin/bio/executive summary
- 05_tracking: application + networking tracker CSVs

## Git workflow (suggested)
- Branch per application: app/<company>-<req>-<level>-<track>
- Merge into main after sending
- Tag sent commits: sent-<company>-<req>-YYYY-MM-DD
EOF

# .gitignore (recommended defaults)
cat > "${ROOT}/.gitignore" <<'EOF'
# Outputs and binaries
*.pdf
*.docx
*.pages

# Immutable application archive (often contains JDs, PDFs)
02_company_applications/

# OS noise
.DS_Store
Thumbs.db
EOF

echo "Done."
echo "Next:"
echo "  cd ${ROOT}"
echo "  git init"
echo "  git add ."
echo "  git commit -m \"Initialize job search repo structure\""
