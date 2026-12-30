import Mathlib.Data.ZMod.Basic
import Lean.Elab.Tactic.Omega

namespace MILO.SC10Mod9

/-!
# Teorema #1372 de MILO (`MILO.SC10Mod9.cuadrados`)

Extracto autocontenido del Teorema `#1372` del Índice Maestro de MILO, procedente de
`FORMAL_N3/SC10Mod9_8_104.lean` (Sección 8.104, línea 7).

Demuestra que en `R = ZMod 9`, las clases `1` y `-1` satisfacen `x ^ 2 = 1`, base del
filtro modular en `ZMod 9` que fuerza `3 ∣ h` en la ecuación `x^2 + r^(4c) = p^h * q^(2b)`
de `#10 SC`.
-/

abbrev R := ZMod 9

/-- **Teorema #1372 de MILO (`cuadrados`)**:
    En `ZMod 9`, si `x = 1 ∨ x = -1`, entonces `x ^ 2 = 1`. -/
theorem cuadrados : ∀ x : R, x = 1 ∨ x = -1 → x ^ 2 = 1 := by decide

#print axioms cuadrados

end MILO.SC10Mod9
