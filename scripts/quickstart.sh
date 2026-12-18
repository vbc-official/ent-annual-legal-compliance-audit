#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="025"
SKILL_SLUG="ent-annual-legal-compliance-audit"
REPO_URL="https://github.com/vbc-official/ent-annual-legal-compliance-audit.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Bộ hồ sơ pháp nhân" "Giấy chứng nhận ĐKDN, Điều lệ, Giấy chứng nhận phần vốn góp/Sổ cổ đông, Danh sách UBO và giấy phép con."
  printf '  - %s: %s\n' "Hồ sơ quản trị & Sổ sách nội bộ" "Biên bản họp/Nghị quyết HĐTV, HĐQT, ĐHĐCĐ thường niên, hợp đồng giao dịch với người có liên quan."
  printf '  - %s: %s\n' "Tình trạng Thuế, Báo cáo & Lao động" "Báo cáo tài chính đã nộp, tình trạng hóa đơn, bảng kê lao động, nội quy lao động và tình hình đóng BHXH."
  printf '  - %s: %s\n' "Tài sản SHTT & Hợp đồng mẫu" "Văn bằng nhãn hiệu/bản quyền (ngày hết hạn), hợp đồng lao động mẫu và hợp đồng thương mại chính."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bảng câu hỏi kiểm toán tuân thủ pháp lý doanh nghiệp hằng năm (50+ điểm kiểm tra)."
  printf '%s\n' "2. [ ] Báo cáo phát hiện rủi ro pháp lý (Red-Flag Summary) phân loại theo mức độ ưu tiên."
  printf '%s\n' "3. [ ] Kế hoạch hành động khắc phục (Remediation Action Plan) kèm thời hạn và đầu mối."
  printf '%s\n' "4. [ ] Lịch tuân thủ pháp lý hằng năm (Annual Compliance Calendar) cho doanh nghiệp."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
