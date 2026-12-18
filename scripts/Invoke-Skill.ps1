<#
.SYNOPSIS
PowerShell runner for standalone skill repository ent-annual-legal-compliance-audit.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/ent-annual-legal-compliance-audit'
)

$ErrorActionPreference = 'Stop'
$SkillId = '025'
$SkillSlug = 'ent-annual-legal-compliance-audit'
$RepoUrl = 'https://github.com/vbc-official/ent-annual-legal-compliance-audit.git'

$RequiredInputs = @(
    @{ Field = 'Bộ hồ sơ pháp nhân'; Detail = 'Giấy chứng nhận ĐKDN, Điều lệ, Giấy chứng nhận phần vốn góp/Sổ cổ đông, Danh sách UBO và giấy phép con.' },
    @{ Field = 'Hồ sơ quản trị & Sổ sách nội bộ'; Detail = 'Biên bản họp/Nghị quyết HĐTV, HĐQT, ĐHĐCĐ thường niên, hợp đồng giao dịch với người có liên quan.' },
    @{ Field = 'Tình trạng Thuế, Báo cáo & Lao động'; Detail = 'Báo cáo tài chính đã nộp, tình trạng hóa đơn, bảng kê lao động, nội quy lao động và tình hình đóng BHXH.' },
    @{ Field = 'Tài sản SHTT & Hợp đồng mẫu'; Detail = 'Văn bằng nhãn hiệu/bản quyền (ngày hết hạn), hợp đồng lao động mẫu và hợp đồng thương mại chính.' }
)
$Checklist = @(
    'Bảng câu hỏi kiểm toán tuân thủ pháp lý doanh nghiệp hằng năm (50+ điểm kiểm tra).',
    'Báo cáo phát hiện rủi ro pháp lý (Red-Flag Summary) phân loại theo mức độ ưu tiên.',
    'Kế hoạch hành động khắc phục (Remediation Action Plan) kèm thời hạn và đầu mối.',
    'Lịch tuân thủ pháp lý hằng năm (Annual Compliance Calendar) cho doanh nghiệp.'
)

$WorkflowSteps = @(
    @{ Step = 'Kiểm toán hồ sơ Đăng ký kinh doanh và Lưu giữ tài liệu (Điều 11 LDN)'; Actions = @('Đối chiếu thông tin thực tế (trụ sở, người đại diện, vốn thực góp, thành viên/cổ đông, UBO, ngành nghề đang kinh doanh) với thông tin trên Cổng thông tin quốc gia.', 'Kiểm tra việc lưu giữ đầy đủ tài liệu bắt buộc tại trụ sở chính (Điều lệ, Sổ đăng ký thành viên/cổ đông, Biên bản họp, Nghị quyết, BCTC hằng năm).') },
    @{ Step = 'Kiểm tra tuân thủ Quản trị công ty và Giao dịch liên kết'; Actions = @('Rà soát việc tổ chức ĐHĐCĐ thường niên (với CTCP) trong vòng 04 tháng đầu năm và việc ban hành nghị quyết thông qua BCTC.', 'Kiểm tra các hợp đồng ký với thành viên, cổ đông lớn, người quản lý hoặc công ty liên quan đã được HĐTV/HĐQT/ĐHĐCĐ chấp thuận đúng thẩm quyền chưa.') },
    @{ Step = 'Rà soát Giấy phép con, Sở hữu trí tuệ và An toàn vận hành'; Actions = @('Kiểm tra thời hạn hiệu lực của các giấy phép con chuyên ngành, chứng chỉ hành nghề, giấy chứng nhận PCCC, ATTP.', 'Kiểm tra ngày hết hạn của văn bằng nhãn hiệu (chu kỳ 10 năm), chữ ký số, tên miền và bản quyền phần mềm.') },
    @{ Step = 'Rà soát tuân thủ Lao động, BHXH và Báo cáo thống kê/đầu tư'; Actions = @('Kiểm tra Nội quy lao động (bắt buộc đăng ký nếu sử dụng từ 10 lao động trở lên), hợp đồng lao động, thang bảng lương và báo cáo tình hình sử dụng lao động 6 tháng/hằng năm.', 'Kiểm tra các báo cáo định kỳ đặc thù (báo cáo đầu tư nếu là FDI, báo cáo nhượng quyền nếu có, báo cáo môi trường).') },
    @{ Step = 'Lập Báo cáo đánh giá rủi ro (Red-Flag Report) và Kế hoạch khắc phục'; Actions = @('Phân loại các lỗi tìm thấy theo mức độ rủi ro (Cao / Trung bình / Thấp) kèm mức phạt hành chính tham chiếu nếu không khắc phục.', 'Lập lộ trình hành động khắc phục cụ thể (Action Plan) theo thứ tự ưu tiên và phân công người phụ trách.') }
)
$Rules = @(
    'Danh mục tài liệu bắt buộc lưu giữ tại trụ sở chính (Điều 11 Luật Doanh nghiệp): Điều lệ, quy chế nội bộ, sổ đăng ký thành viên/cổ đông, văn bằng bảo hộ SHTT, tài liệu khẳng định quyền sở hữu tài sản, biên bản họp và nghị quyết, cáo bạch/báo cáo kiểm toán/BCTC hằng năm, danh sách UBO.',
    'Ngưỡng Nội quy lao động: Doanh nghiệp sử dụng từ 10 người lao động trở lên phải có Nội quy lao động bằng văn bản và đăng ký tại cơ quan chuyên môn về lao động cấp tỉnh/được phân cấp.',
    'Chu kỳ rà soát: Tối thiểu 01 lần/năm (nên thực hiện vào Quý IV hoặc Quý I) và rà soát đột xuất trước mỗi đợt thay đổi cấu trúc vốn lớn.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Kiểm toán tuân thủ pháp lý doanh nghiệp định kỳ hằng năm'
            Category = 'Pháp lý Doanh nghiệp & Đăng ký Kinh doanh'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
