#!/usr/bin/env python3
"""Python runner and input validator for ent-annual-legal-compliance-audit."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "025",
  "slug": "ent-annual-legal-compliance-audit",
  "title": "Kiểm toán tuân thủ pháp lý doanh nghiệp định kỳ hằng năm",
  "description": "Hướng dẫn rà soát toàn diện tình trạng tuân thủ pháp luật doanh nghiệp định kỳ hằng năm (Corporate Health Check), bao gồm hồ sơ ĐKKD, quản trị nội bộ, nghĩa vụ thuế-kế toán, lao động, sở hữu trí tuệ và giấy phép con.",
  "category": "Pháp lý Doanh nghiệp & Đăng ký Kinh doanh",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Bộ hồ sơ pháp nhân",
      "detail": "Giấy chứng nhận ĐKDN, Điều lệ, Giấy chứng nhận phần vốn góp/Sổ cổ đông, Danh sách UBO và giấy phép con."
    },
    {
      "field": "Hồ sơ quản trị & Sổ sách nội bộ",
      "detail": "Biên bản họp/Nghị quyết HĐTV, HĐQT, ĐHĐCĐ thường niên, hợp đồng giao dịch với người có liên quan."
    },
    {
      "field": "Tình trạng Thuế, Báo cáo & Lao động",
      "detail": "Báo cáo tài chính đã nộp, tình trạng hóa đơn, bảng kê lao động, nội quy lao động và tình hình đóng BHXH."
    },
    {
      "field": "Tài sản SHTT & Hợp đồng mẫu",
      "detail": "Văn bằng nhãn hiệu/bản quyền (ngày hết hạn), hợp đồng lao động mẫu và hợp đồng thương mại chính."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Kiểm toán hồ sơ Đăng ký kinh doanh và Lưu giữ tài liệu (Điều 11 LDN)",
      "actions": [
        "Đối chiếu thông tin thực tế (trụ sở, người đại diện, vốn thực góp, thành viên/cổ đông, UBO, ngành nghề đang kinh doanh) với thông tin trên Cổng thông tin quốc gia.",
        "Kiểm tra việc lưu giữ đầy đủ tài liệu bắt buộc tại trụ sở chính (Điều lệ, Sổ đăng ký thành viên/cổ đông, Biên bản họp, Nghị quyết, BCTC hằng năm)."
      ]
    },
    {
      "stepTitle": "Kiểm tra tuân thủ Quản trị công ty và Giao dịch liên kết",
      "actions": [
        "Rà soát việc tổ chức ĐHĐCĐ thường niên (với CTCP) trong vòng 04 tháng đầu năm và việc ban hành nghị quyết thông qua BCTC.",
        "Kiểm tra các hợp đồng ký với thành viên, cổ đông lớn, người quản lý hoặc công ty liên quan đã được HĐTV/HĐQT/ĐHĐCĐ chấp thuận đúng thẩm quyền chưa."
      ]
    },
    {
      "stepTitle": "Rà soát Giấy phép con, Sở hữu trí tuệ và An toàn vận hành",
      "actions": [
        "Kiểm tra thời hạn hiệu lực của các giấy phép con chuyên ngành, chứng chỉ hành nghề, giấy chứng nhận PCCC, ATTP.",
        "Kiểm tra ngày hết hạn của văn bằng nhãn hiệu (chu kỳ 10 năm), chữ ký số, tên miền và bản quyền phần mềm."
      ]
    },
    {
      "stepTitle": "Rà soát tuân thủ Lao động, BHXH và Báo cáo thống kê/đầu tư",
      "actions": [
        "Kiểm tra Nội quy lao động (bắt buộc đăng ký nếu sử dụng từ 10 lao động trở lên), hợp đồng lao động, thang bảng lương và báo cáo tình hình sử dụng lao động 6 tháng/hằng năm.",
        "Kiểm tra các báo cáo định kỳ đặc thù (báo cáo đầu tư nếu là FDI, báo cáo nhượng quyền nếu có, báo cáo môi trường)."
      ]
    },
    {
      "stepTitle": "Lập Báo cáo đánh giá rủi ro (Red-Flag Report) và Kế hoạch khắc phục",
      "actions": [
        "Phân loại các lỗi tìm thấy theo mức độ rủi ro (Cao / Trung bình / Thấp) kèm mức phạt hành chính tham chiếu nếu không khắc phục.",
        "Lập lộ trình hành động khắc phục cụ thể (Action Plan) theo thứ tự ưu tiên và phân công người phụ trách."
      ]
    }
  ],
  "rules": [
    "Danh mục tài liệu bắt buộc lưu giữ tại trụ sở chính (Điều 11 Luật Doanh nghiệp): Điều lệ, quy chế nội bộ, sổ đăng ký thành viên/cổ đông, văn bằng bảo hộ SHTT, tài liệu khẳng định quyền sở hữu tài sản, biên bản họp và nghị quyết, cáo bạch/báo cáo kiểm toán/BCTC hằng năm, danh sách UBO.",
    "Ngưỡng Nội quy lao động: Doanh nghiệp sử dụng từ 10 người lao động trở lên phải có Nội quy lao động bằng văn bản và đăng ký tại cơ quan chuyên môn về lao động cấp tỉnh/được phân cấp.",
    "Chu kỳ rà soát: Tối thiểu 01 lần/năm (nên thực hiện vào Quý IV hoặc Quý I) và rà soát đột xuất trước mỗi đợt thay đổi cấu trúc vốn lớn."
  ],
  "pitfalls": [
    "Doanh nghiệp hoạt động nhiều năm nhưng không có Sổ đăng ký thành viên/cổ đông và không lưu Biên bản họp ĐHĐCĐ thường niên.",
    "Để giấy phép con, chứng chỉ hành nghề hoặc nhãn hiệu hết hạn mà không gia hạn kịp thời.",
    "Không cập nhật thay đổi thông tin đăng ký doanh nghiệp quá thời hạn 10 ngày dẫn đến bị phạt theo Nghị định 122/2021/NĐ-CP."
  ],
  "checklist": [
    "Bảng câu hỏi kiểm toán tuân thủ pháp lý doanh nghiệp hằng năm (50+ điểm kiểm tra).",
    "Báo cáo phát hiện rủi ro pháp lý (Red-Flag Summary) phân loại theo mức độ ưu tiên.",
    "Kế hoạch hành động khắc phục (Remediation Action Plan) kèm thời hạn và đầu mối.",
    "Lịch tuân thủ pháp lý hằng năm (Annual Compliance Calendar) cho doanh nghiệp."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
