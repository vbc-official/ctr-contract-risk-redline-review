#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
  "id": "124",
  "slug": "ctr-contract-risk-redline-review",
  "title": "Thẩm định rủi ro hợp đồng 15 điểm trọng yếu và đề xuất sửa đổi (Redline)",
  "description": "Rà soát, thẩm định toàn diện hợp đồng B2B do đối tác gửi đến theo danh mục 15 điểm rủi ro pháp lý - thương mại trọng yếu, phân loại mức độ rủi ro (Cao/Trung bình/Thấp) và viết sẵn câu chữ đề xuất sửa đổi (Redline) để đàm phán.",
  "category": "Hợp đồng B2B & Hành chính Nghị định 30/2020",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Văn bản dự thảo Hợp đồng",
      "detail": "Toàn văn dự thảo hợp đồng và phụ lục (hoặc các điều khoản chính cần rà soát)."
    },
    {
      "field": "Vị thế của Doanh nghiệp",
      "detail": "Bên Mua/Khách hàng hay Bên Bán/Nhà cung cấp; quy mô giá trị hợp đồng."
    },
    {
      "field": "Mục tiêu ưu tiên đàm phán",
      "detail": "Ưu tiên bảo vệ dòng tiền, tiến độ, sở hữu trí tuệ hay giới hạn trách nhiệm bồi thường."
    },
    {
      "field": "Bối cảnh giao dịch",
      "detail": "Giao dịch một lần hay dài hạn, có yếu tố nước ngoài hoặc tài sản/dữ liệu nhạy cảm không."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Kiểm tra Nhóm 1 (Pháp lý nền tảng - Điểm 1 đến 4)",
      "actions": [
        "1. Tư cách chủ thể & Thẩm quyền ký (kiểm tra Giấy UQ nếu không phải ĐDPL); 2. Đối tượng & Phạm vi công việc (Scope) có rõ ràng để tránh làm không công; 3. Luật áp dụng & Cơ quan giải quyết tranh chấp (tránh chọn Tòa án nước ngoài bất lợi nếu giao dịch nội địa); 4. Điều khoản hiệu lực & Ưu tiên tài liệu.",
        "Đánh dấu các lỗi có thể làm hợp đồng vô hiệu từng phần hoặc toàn bộ."
      ]
    },
    {
      "stepTitle": "Kiểm tra Nhóm 2 (Thương mại & Dòng tiền - Điểm 5 đến 9)",
      "actions": [
        "5. Giá cả, thuế & chi phí ẩn; 6. Điều kiện & thời hạn thanh toán (cảnh giác điều khoản 'Pay-when-paid' hoặc thanh toán phụ thuộc nghiệm thu bên thứ ba); 7. Giao nhận & Chuyển rủi ro; 8. Quy trình nghiệm thu (tránh nghiệm thu cảm tính không có deadline); 9. Hóa đơn GTGT chuẩn NĐ 70/2025.",
        "Đề xuất bổ sung thời hạn phản hồi nghiệm thu tối đa 05-07 ngày làm việc."
      ]
    },
    {
      "stepTitle": "Kiểm tra Nhóm 3 (Chế tài & Bảo vệ tài sản - Điểm 10 đến 15)",
      "actions": [
        "10. Phạt vi phạm (kiểm tra trần 8% LTM) & Bồi thường thiệt hại (tránh bồi thường gián tiếp/không giới hạn); 11. Giới hạn trách nhiệm (Liability Cap); 12. Sở hữu trí tuệ (IP) & Bảo mật (NDA); 13. Bảo vệ dữ liệu cá nhân; 14. Đơn phương chấm dứt & Gia hạn tự động; 15. Bất khả kháng & Bảo hành.",
        "Phát hiện các điều khoản bất cân xứng (ví dụ: đối tác được quyền chấm dứt bất kỳ lúc nào không phạt, còn bên mình chấm dứt bị phạt nặng)."
      ]
    },
    {
      "stepTitle": "Phân loại Rủi ro (Đỏ/Vàng/Xanh) và Soạn bảng Redline",
      "actions": [
        "Xếp hạng từng vấn đề: Mức ĐỎ (Deal-breaker - Bắt buộc sửa trước khi ký), Mức VÀNG (Cần thương lượng hoặc có phương án dự phòng), Mức XANH (Chấp nhận được).",
        "Với mỗi điểm Đỏ/Vàng, trích dẫn nguyên văn câu gốc của đối tác và viết sẵn 01 đoạn văn bản sửa đổi (Proposed Redline) cân bằng, chuyên nghiệp để copy dán vào file Word."
      ]
    },
    {
      "stepTitle": "Tổng hợp Tóm tắt điều hành (Executive Summary) cho Ban Giám đốc",
      "actions": [
        "Đưa ra khuyến nghị rõ ràng: Ký ngay / Ký sau khi sửa X điểm Đỏ / Không nên ký.",
        "Gợi ý phương án nhượng bộ chiến lược (Fallback position) nếu đối tác cứng rắn ở một số điều khoản thương mại."
      ]
    }
  ],
  "rules": [
    "Bảng thẩm định chuẩn 5 cột: [Điều/Khoản] | [Mức độ rủi ro: Đỏ/Vàng/Xanh] | [Phân tích rủi ro thực tế] | [Đề xuất sửa đổi (Redline)] | [Phương án lùi (Fallback)].",
    "Nguyên tắc cân xứng (Reciprocity): Mọi quyền đơn phương chấm dứt, phạt vi phạm, bảo mật và bồi thường thiệt hại nên áp dụng đối xứng cho cả hai bên.",
    "Cảnh báo bẫy 'Tự động gia hạn' (Auto-renewal) và 'Thanh toán khi khách hàng cuối trả tiền' (Pay-when-paid) trong hợp đồng B2B."
  ],
  "pitfalls": [
    "Chỉ sửa câu chữ mang tính lý thuyết chung chung mà không viết sẵn đoạn Redline cụ thể để đội kinh doanh gửi lại cho đối tác.",
    "Quên kiểm tra phần Phụ lục đính kèm (nơi thường chứa các bảng giá, SLA hoặc điều khoản miễn trừ trách nhiệm quan trọng nhất).",
    "Sửa quá nhiều tiểu tiết không quan trọng (mức Xanh) làm kéo dài thời gian chốt hợp đồng và gây khó chịu cho đối tác."
  ],
  "checklist": [
    "Báo cáo thẩm định rủi ro hợp đồng theo đủ 15 điểm trọng yếu.",
    "Bảng tổng hợp phân loại rủi ro (Đỏ/Vàng/Xanh) kèm giải thích hậu quả thực tế.",
    "Câu chữ đề xuất sửa đổi (Redline) sẵn sàng copy-paste vào dự thảo hợp đồng.",
    "Khuyến nghị phê duyệt ký kết và phương án nhượng bộ (Fallback) khi đàm phán."
  ]
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
