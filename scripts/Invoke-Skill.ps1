<#
.SYNOPSIS
PowerShell runner for standalone skill repository ctr-contract-risk-redline-review.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/ctr-contract-risk-redline-review'
)

$ErrorActionPreference = 'Stop'
$SkillId = '124'
$SkillSlug = 'ctr-contract-risk-redline-review'
$RepoUrl = 'https://github.com/vbc-official/ctr-contract-risk-redline-review.git'

$RequiredInputs = @(
    @{ Field = 'Văn bản dự thảo Hợp đồng'; Detail = 'Toàn văn dự thảo hợp đồng và phụ lục (hoặc các điều khoản chính cần rà soát).' },
    @{ Field = 'Vị thế của Doanh nghiệp'; Detail = 'Bên Mua/Khách hàng hay Bên Bán/Nhà cung cấp; quy mô giá trị hợp đồng.' },
    @{ Field = 'Mục tiêu ưu tiên đàm phán'; Detail = 'Ưu tiên bảo vệ dòng tiền, tiến độ, sở hữu trí tuệ hay giới hạn trách nhiệm bồi thường.' },
    @{ Field = 'Bối cảnh giao dịch'; Detail = 'Giao dịch một lần hay dài hạn, có yếu tố nước ngoài hoặc tài sản/dữ liệu nhạy cảm không.' }
)
$Checklist = @(
    'Báo cáo thẩm định rủi ro hợp đồng theo đủ 15 điểm trọng yếu.',
    'Bảng tổng hợp phân loại rủi ro (Đỏ/Vàng/Xanh) kèm giải thích hậu quả thực tế.',
    'Câu chữ đề xuất sửa đổi (Redline) sẵn sàng copy-paste vào dự thảo hợp đồng.',
    'Khuyến nghị phê duyệt ký kết và phương án nhượng bộ (Fallback) khi đàm phán.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Thẩm định rủi ro hợp đồng 15 điểm trọng yếu và đề xuất sửa đổi (Redline)'
            Category = 'Hợp đồng B2B & Hành chính Nghị định 30/2020'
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
