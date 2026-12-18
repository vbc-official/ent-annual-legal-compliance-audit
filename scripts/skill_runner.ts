import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
