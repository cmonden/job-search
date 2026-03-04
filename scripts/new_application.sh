#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 4 ]; then
  echo "Usage:"
  echo "  ./scripts/new_application.sh <Company> <ReqID> <Level> <Track> [JobTitle]"
  echo ""
  echo "Example:"
  echo "  ./scripts/new_application.sh Amazon 123456 director data-engineering \"Director Data Engineering\""
  exit 1
fi

COMPANY="$1"
REQ="$2"
LEVEL="$3"
TRACK="$4"
JOBTITLE="${5:-}"

DATE=$(date +%Y-%m-%d)
MONTH=$(date +%Y-%m)

ROOT="02_company_applications"
TRACKING="05_tracking/applications.csv"

APP_DIR="${ROOT}/${COMPANY}/${MONTH}/req-${REQ}"

echo "Creating application folder:"
echo "  ${APP_DIR}"

mkdir -p "${APP_DIR}"

# ---- Create submission_log.md ----

cat > "${APP_DIR}/submission_log.md" <<EOF
# Submission Log

## Identifiers
- Company: ${COMPANY}
- Req ID: ${REQ}
- Job Title (as posted): ${JOBTITLE}
- Target Level: ${LEVEL}
- Track: ${TRACK}
- Location / Remote:
- Source (referral / recruiter / inbound / job board):

## Key dates
- Resume tailored on:
- Applied on:
- Follow-up #1:
- Follow-up #2:

## People
- Recruiter:
- Hiring Manager:
- Referrer / internal contact:
- Panel (if known):

## What I sent
- Resume file: resume_sent.pdf
- Cover letter file: cover_sent.pdf
- Portfolio/links included:
  - LinkedIn:
  - GitHub:
  - Writing/Case study:

## JD notes (high-signal excerpts)

### Must-have requirements
- 

### Preferred requirements
- 

### Keywords mirrored
- 

### Gaps / risks
- 

## Tailoring decisions

### Summary positioning
-

### Leadership scope emphasized
-

### Key proof points emphasized
1.
2.
3.

### De-emphasized content
-

### Tech keywords added
-

## Interview loop notes

### Recruiter screen
Date:
Notes:

### Hiring manager
Date:
Notes:

### System / architecture
Date:
Notes:

### Leadership / executive
Date:
Notes:

## Status
- Current stage:
- Next step:
- Last contact:
- Decision:
EOF

# ---- create placeholder files ----

touch "${APP_DIR}/resume_sent.pdf"
touch "${APP_DIR}/cover_sent.pdf"
touch "${APP_DIR}/job_description.pdf"

# ---- Update tracking CSV (optional but recommended) ----

if [ -f "${TRACKING}" ]; then
  echo "Updating tracking CSV"

  echo "${DATE},${COMPANY},req-${REQ},${JOBTITLE},${LEVEL},${TRACK},,,manual,,,,applied,active,${DATE},,medium,,,,,,,,," >> "${TRACKING}"
else
  echo "Tracking CSV not found: ${TRACKING}"
fi

echo ""
echo "Application scaffold created."
echo ""
echo "Next steps:"
echo "1. Save the job description to:"
echo "   ${APP_DIR}/job_description.pdf"
echo ""
echo "2. Tailor resume variant under:"
echo "   01_targets/${LEVEL}/${TRACK}/"
echo ""
echo "3. Copy final files to:"
echo "   ${APP_DIR}/resume_sent.pdf"
echo "   ${APP_DIR}/cover_sent.pdf"
echo ""
echo "4. Tag commit when sending:"
echo "   git tag sent-${COMPANY}-${REQ}-$(date +%Y-%m-%d)"
echo ""

BRANCH="app/${COMPANY}-${REQ}-${LEVEL}-${TRACK}"
git checkout -b "$BRANCH" 2>/dev/null || true
