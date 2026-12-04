#!/usr/bin/env bash
# Font test sheet for the terminal: primary font plus fallback.
#
# Run it in the terminal you want to check:  bash ghostty/font-test.sh
# The primary font here has a small character set, so Greek, sub- and
# superscripts, most math and many UI symbols come from the fallback font.
# Rows are tagged with where their glyphs come from:
#   [P] primary font only    [F] fallback only    [M] mixed within the row
# What to look for is written under each heading.

B=$'\e[1m'; I=$'\e[3m'; D=$'\e[2m'; U=$'\e[4m'; R=$'\e[0m'
h() { printf '\n%s%s%s  %s%s%s\n' "$B$U" "$1" "$R" "$D" "$2" "$R"; }

h "1. Primary font, four styles" "reference for weight, size and slant"
cat <<EOF
[P] The quick brown fox jumps over the lazy dog  0123456789  {}[]()<>
[P] ${B}The quick brown fox jumps over the lazy dog  0123456789  {}[]()<>${R}
[P] ${I}The quick brown fox jumps over the lazy dog  0123456789  {}[]()<>${R}
[P] ${B}${I}The quick brown fox jumps over the lazy dog  0123456789  {}[]()<>${R}
[P] il1I| O0o  rn m  -_=+ ~\` '" ,.;:  != == <= >= -> => |> <| ::  /* */
EOF

h "2. Width: every glyph must sit in exactly one cell" "the bars must line up with the ruler"
cat <<EOF
    |a|b|c|d|e|f|g|h|i|j|k|l|m|n|o|p|q|r|s|t|u|v|w|x|y|z|   ruler
[F] |α|β|γ|δ|ε|ζ|η|θ|ι|κ|λ|ν|ξ|ο|π|ρ|σ|τ|υ|φ|χ|ψ|ω|ϑ|ϕ|ϵ|
[F] |Γ|Δ|Θ|Λ|Ξ|Π|Σ|Φ|Ψ|Ω|⁰|¹|²|³|⁴|⁵|⁶|⁷|⁸|⁹|⁺|⁻|₀|₁|₂|₃|
[F] |∇|∈|∉|⊂|⊆|∪|∩|∀|∃|∅|ℏ|ℓ|ℝ|ℂ|ℤ|⊗|⊕|∝|≃|≅|≪|≫|∼|≲|≳|′|
[M] |±|×|÷|·|√|∞|∂|∑|∏|∫|≈|≡|≠|≤|≥|←|→|↑|↓|↔|⇐|⇒|⇔|↦|⟨|⟩|
[F] |✓|✗|★|☆|●|○|◆|◇|□|▪|⏺|⎿|❯|※|⚠|♯|⚙|☐|☑|☒|⌘|⌥|⇧|⏎|⌫|␣|
EOF

h "3. Mixed in running text" "fallback glyphs should match in height, weight and baseline"
cat <<EOF
[M] ΔE = ℏω,  σ² ≈ 0.1 eV/Å,  ∇·F = −∂ρ/∂t,  ⟨ψ|H|ψ⟩ ≥ E₀,  kᵦT ≪ ℏω
[M] drift 7 × 10⁻⁹ eV/atom over 200 steps;  H₂O, CO₂, SiO₂, Li₇La₃Zr₂O₁₂
[M] x₁² + x₂² ≤ r²,  ∑ᵢ mᵢvᵢ = 0,  ∫₀^∞ e⁻ˣ dx = 1,  μ ± 2σ,  α → β ⇒ γ
[M] rcut = 5.0 Å, λ = 0.5 μm, T = 300 K, P = 1 atm, θ ∈ [0, π), ∀ε > 0 ∃δ
[M] f: ℝ³ → ℝ,  A ⊗ B ⊕ C,  a ∝ b,  a ≃ b ≅ c,  p ∧ q ∨ ¬r,  A ⊆ B ∪ ∅
[M] ${B}ΔE = ℏω,  σ² ≈ 0.1 eV/Å,  ⟨ψ|H|ψ⟩ ≥ E₀${R}   ${D}bold: fallback should thicken too${R}
[M] ${I}ΔE = ℏω,  σ² ≈ 0.1 eV/Å,  ⟨ψ|H|ψ⟩ ≥ E₀${R}   ${D}italic: fallback should slant too${R}
EOF

h "4. Sub- and superscripts, accents" "small but legible; accents centred over the letter"
cat <<EOF
[F] x⁰ x¹ x² x³ x⁴ x⁵ x⁶ x⁷ x⁸ x⁹ x⁺ x⁻ x⁼ x⁽ⁿ⁾ xⁱ      10⁻³ 10⁶ 2⁻¹
[F] x₀ x₁ x₂ x₃ x₄ x₅ x₆ x₇ x₈ x₉ x₊ x₋ x₌ x₍ₙ₎ xᵢ xⱼ    aₘₙ Tₑ vₓ rₖ
[M] x̂  ỹ  z̄  ẋ  ẍ  r⃗  n̂ · ∇φ   p′ p″ p‴   45°  5‰
EOF

h "5. Box drawing" "lines must join without gaps; square corners are primary, round and heavy are fallback"
cat <<EOF
[P] ┌──────────┬──────────┐   [M] ╭──────────┬──────────╮   [F] ┏━━━━━━━━━━┳━━━━━━━━━━┓
    │ energy   │ −3.21 eV │       │ energy   │ −3.21 eV │       ┃ energy   ┃ −3.21 eV ┃
    ├──────────┼──────────┤       ├──────────┼──────────┤       ┣━━━━━━━━━━╋━━━━━━━━━━┫
    │ force    │  0.04    │       │ force    │  0.04    │       ┃ force    ┃  0.04    ┃
    └──────────┴──────────┘       ╰──────────┴──────────╯       ┗━━━━━━━━━━┻━━━━━━━━━━┛
[P] ╔══════════╦══════════╗   ╱╲╱╲╱╲  ╳╳╳
    ╚══════════╩══════════╝   ╲╱╲╱╲╱
EOF

h "6. Blocks, bars and braille" "steps even, bars touch, braille dots evenly spaced"
cat <<EOF
[P] ▁▂▃▄▅▆▇█▇▆▅▄▃▂▁  ▏▎▍▌▋▊▉█  ░░▒▒▓▓██  ████████░░░░ 67%
[F] ⠋⠙⠹⠸⠼⠴⠦⠧⠇⠏  ⣾⣽⣻⢿⡿⣟⣯⣷  ⡀⡄⡆⡇⣇⣧⣷⣿  ⠁⠂⠄⡀⢀⠠⠐⠈
[M] ████▌ 4.5/8   ▕████████▏   ◐◑◒◓  ◦•●  ▪■  ▫□
EOF

h "7. Interface symbols used by command-line tools" "same visual size across a row, none wider than a cell"
cat <<EOF
[F] spinner   · ✢ ✳ ✶ ✻ ✽ ✻ ✶ ✳ ✢ ·        bullets  ⏺ ● ○ ◉ ◎ ◆ ◇ ▪ ‣ •
[F] prompts   ❯ ❮ ⏵ ⏵⏵ ⏸ ⏹ ⎿ ※ ⁓            checks   ✓ ✔ ✗ ✘ ☐ ☑ ☒
[M] arrows    ← → ↑ ↓ ↔ ↕ ↗ ↘ ↙ ↖  ⇐ ⇒ ⇑ ⇓ ⇔  ↦ ↩ ↪ ⟶ ⟵ ⟹ ⟸ ⟺
[M] triangles ▶ ▷ ◀ ◁ ▲ △ ▼ ▽              stars    ★ ☆ ✦ ✧ ✱
[F] keys      ⌘ ⌥ ⇧ ⌃ ⏎ ⎋ ⌫ ⇥ ␣            signs    ⚠ ⚡ ⚙ ⏱ ✎ ♯ ♭
[M] text      – — … ‘ ’ “ ” ‹ › « » • † ‡ § ¶ © ® ™ ‽ ⁂ ∴ ∵
EOF

h "8. Symbols that also exist as colour emoji" "all of these should be plain one-colour text, one cell wide"
cat <<EOF
[F] ✳ ✴ ❇ ‼ ⁉ ↩ ↪ ⚠ ☑ ✔ ✖ ⏸ ⏹ ⏺ ▶ ◀ ☀ ☁ ♠ ♥ ♦ ♣      |✳|✴|❇|⚠|☑|✔|✖|▶|◀|
[F] |⚡|  ${D}two cells wide by definition (Unicode marks it wide), so a gap after it is correct${R}
EOF

h "9. Mathematical alphabets" "each a single cell; double-struck and script forms distinct"
cat <<EOF
[F] ℝ ℂ ℤ ℕ ℚ 𝔸 𝔹 𝕜 𝟙   ℋ ℒ ℬ 𝒜 𝒪 𝓛   𝐀 𝐁 𝑎 𝑏   ℏ ℓ ∂ ∇ ∆ ∮ ∬ ∛
EOF

h "10. A realistic block" "this is roughly what a journal or an agent's report looks like"
cat <<EOF
  ${B}Results${R}  ${D}(64 Si atoms, 200 steps, Δt = 1 fs)${R}
  ┌────────────┬───────────────┬────────────┐
  │ model      │ drift eV/atom │ ns/day     │
  ├────────────┼───────────────┼────────────┤
  │ small      │ 7 × 10⁻⁹      │ 41.2 ± 0.3 │
  │ large      │ 3 × 10⁻⁸      │ 12.7 ± 0.1 │
  └────────────┴───────────────┴────────────┘
  ⏺ ${B}Done${R} ✓ tests 10/10   ⚠ fp32 case not rerun   → next: ∂E/∂rᵢ check
    ⎿ ‖F‖∞ ≤ 0.04 eV/Å,  ⟨E⟩ = −3.21 eV,  σ(E) ≈ 2 meV,  R² = 0.998
  ${D}✻ Working… (12s · ↑ 1.2k tokens)${R}
EOF
echo
