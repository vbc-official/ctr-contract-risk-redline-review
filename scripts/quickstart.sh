#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="124"
SKILL_SLUG="ctr-contract-risk-redline-review"
REPO_URL="https://github.com/vbc-official/ctr-contract-risk-redline-review.git"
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
  printf '  - %s: %s\n' "Văn bản dự thảo Hợp đồng" "Toàn văn dự thảo hợp đồng và phụ lục (hoặc các điều khoản chính cần rà soát)."
  printf '  - %s: %s\n' "Vị thế của Doanh nghiệp" "Bên Mua/Khách hàng hay Bên Bán/Nhà cung cấp; quy mô giá trị hợp đồng."
  printf '  - %s: %s\n' "Mục tiêu ưu tiên đàm phán" "Ưu tiên bảo vệ dòng tiền, tiến độ, sở hữu trí tuệ hay giới hạn trách nhiệm bồi thường."
  printf '  - %s: %s\n' "Bối cảnh giao dịch" "Giao dịch một lần hay dài hạn, có yếu tố nước ngoài hoặc tài sản/dữ liệu nhạy cảm không."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Báo cáo thẩm định rủi ro hợp đồng theo đủ 15 điểm trọng yếu."
  printf '%s\n' "2. [ ] Bảng tổng hợp phân loại rủi ro (Đỏ/Vàng/Xanh) kèm giải thích hậu quả thực tế."
  printf '%s\n' "3. [ ] Câu chữ đề xuất sửa đổi (Redline) sẵn sàng copy-paste vào dự thảo hợp đồng."
  printf '%s\n' "4. [ ] Khuyến nghị phê duyệt ký kết và phương án nhượng bộ (Fallback) khi đàm phán."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Kiểm tra Nhóm 1 (Pháp lý nền tảng - Điểm 1 đến 4)"
  printf '   - %s\n' "1. Tư cách chủ thể & Thẩm quyền ký (kiểm tra Giấy UQ nếu không phải ĐDPL); 2. Đối tượng & Phạm vi công việc (Scope) có rõ ràng để tránh làm không công; 3. Luật áp dụng & Cơ quan giải quyết tranh chấp (tránh chọn Tòa án nước ngoài bất lợi nếu giao dịch nội địa); 4. Điều khoản hiệu lực & Ưu tiên tài liệu."
  printf '   - %s\n' "Đánh dấu các lỗi có thể làm hợp đồng vô hiệu từng phần hoặc toàn bộ."
  printf '%s\n' "2. Kiểm tra Nhóm 2 (Thương mại & Dòng tiền - Điểm 5 đến 9)"
  printf '   - %s\n' "5. Giá cả, thuế & chi phí ẩn; 6. Điều kiện & thời hạn thanh toán (cảnh giác điều khoản 'Pay-when-paid' hoặc thanh toán phụ thuộc nghiệm thu bên thứ ba); 7. Giao nhận & Chuyển rủi ro; 8. Quy trình nghiệm thu (tránh nghiệm thu cảm tính không có deadline); 9. Hóa đơn GTGT chuẩn NĐ 70/2025."
  printf '   - %s\n' "Đề xuất bổ sung thời hạn phản hồi nghiệm thu tối đa 05-07 ngày làm việc."
  printf '%s\n' "3. Kiểm tra Nhóm 3 (Chế tài & Bảo vệ tài sản - Điểm 10 đến 15)"
  printf '   - %s\n' "10. Phạt vi phạm (kiểm tra trần 8% LTM) & Bồi thường thiệt hại (tránh bồi thường gián tiếp/không giới hạn); 11. Giới hạn trách nhiệm (Liability Cap); 12. Sở hữu trí tuệ (IP) & Bảo mật (NDA); 13. Bảo vệ dữ liệu cá nhân; 14. Đơn phương chấm dứt & Gia hạn tự động; 15. Bất khả kháng & Bảo hành."
  printf '   - %s\n' "Phát hiện các điều khoản bất cân xứng (ví dụ: đối tác được quyền chấm dứt bất kỳ lúc nào không phạt, còn bên mình chấm dứt bị phạt nặng)."
  printf '%s\n' "4. Phân loại Rủi ro (Đỏ/Vàng/Xanh) và Soạn bảng Redline"
  printf '   - %s\n' "Xếp hạng từng vấn đề: Mức ĐỎ (Deal-breaker - Bắt buộc sửa trước khi ký), Mức VÀNG (Cần thương lượng hoặc có phương án dự phòng), Mức XANH (Chấp nhận được)."
  printf '   - %s\n' "Với mỗi điểm Đỏ/Vàng, trích dẫn nguyên văn câu gốc của đối tác và viết sẵn 01 đoạn văn bản sửa đổi (Proposed Redline) cân bằng, chuyên nghiệp để copy dán vào file Word."
  printf '%s\n' "5. Tổng hợp Tóm tắt điều hành (Executive Summary) cho Ban Giám đốc"
  printf '   - %s\n' "Đưa ra khuyến nghị rõ ràng: Ký ngay / Ký sau khi sửa X điểm Đỏ / Không nên ký."
  printf '   - %s\n' "Gợi ý phương án nhượng bộ chiến lược (Fallback position) nếu đối tác cứng rắn ở một số điều khoản thương mại."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Bảng thẩm định chuẩn 5 cột: [Điều/Khoản] | [Mức độ rủi ro: Đỏ/Vàng/Xanh] | [Phân tích rủi ro thực tế] | [Đề xuất sửa đổi (Redline)] | [Phương án lùi (Fallback)]."
  printf '  * %s\n' "Nguyên tắc cân xứng (Reciprocity): Mọi quyền đơn phương chấm dứt, phạt vi phạm, bảo mật và bồi thường thiệt hại nên áp dụng đối xứng cho cả hai bên."
  printf '  * %s\n' "Cảnh báo bẫy 'Tự động gia hạn' (Auto-renewal) và 'Thanh toán khi khách hàng cuối trả tiền' (Pay-when-paid) trong hợp đồng B2B."
    ;;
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
