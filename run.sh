#!/usr/bin/env bash
# Always run Streamlit from the project root (folder containing app.py).
cd "$(dirname "$0")"
python scripts/verify_project.py || exit 1
streamlit run app.py "$@"
