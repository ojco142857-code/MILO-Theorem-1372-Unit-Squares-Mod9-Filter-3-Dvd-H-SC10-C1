import Teorema1372CuadradosMod9SC10

namespace MILO.SC10Mod9.Verificado1372

open MILO.SC10Mod9

/-!
# Verificación estructural y motores del Teorema #1372 de MILO

Este módulo extiende `Teorema1372CuadradosMod9SC10.lean` con cuatro motores estructurales
certificados en Lean 4.36.0 + Mathlib:

1. **Motor 1 (`motor_1_equivalencia_y_clasificacion_cuadrados_mod9`):** Equivalencia exacta
   `x ^ 2 = 1 ↔ (x = 1 ∨ x = -1)` en `ZMod 9` y clasificación completa de todos los cuadrados:
   `∀ x : ZMod 9, x ^ 2 = 0 ∨ x ^ 2 = 1 ∨ x ^ 2 = 4 ∨ x ^ 2 = 7`.
2. **Motor 2 (`motor_2_puente_filtro_3_divide_h_SC10`):** Puente completo de la Sección 8.104:
   si `(p : ZMod 9) ∈ {4, 7}`, `(q : ZMod 9) ∈ {1, -1}`, `(r : ZMod 9) ∈ {1, -1}` y
   `x ^ 2 + r ^ (4 * c) = p ^ h * q ^ (2 * b)`, entonces `3 ∣ h`; además si `h = k + 2 * e`
   con `k % 2 = 1`, entonces `(k + 2 * e) % 6 = 3`.
3. **Motor 3 (`motor_3_estructura_unidades_ZMod9`):** Estructura completa del grupo de unidades
   `(ZMod 9)ˣ` de orden `6`: para toda unidad `u ∈ {1, 2, 4, 5, 7, 8}`, `u ^ 6 = 1`,
   `u ^ 2 ∈ {1, 4, 7}` y `u ^ 3 ∈ {1, -1}`; y las clases `{4, 7}` tienen orden exacto `3`.
4. **Motor 4 (`motor_4_testigo_181_y_necesidad`):** Testigo aritmético de la Sección 8.104
   (`70^2 % 181 = 13`, `13 ≡ 4`, `17 ≡ -1`, `181 ≡ 1 (mod 9)`), necesidad de `x ∈ {1, -1}`
   (`2^2 = 4 ≠ 1`, `4^2 = 7 ≠ 1` en `ZMod 9`), y contraejemplo cuando `p ≡ 1 (mod 9)`
   (`0^2 + 1^4 = 1^1 * 1^2` con `¬ (3 ∣ 1)`).
-/

private theorem cubos_1372 : ∀ x : R, x = 4 ∨ x = 7 → x ^ 3 = 1 := by decide
private theorem residuos_1372 : ∀ (x p : R) (j : Fin 3),
    (p = 4 ∨ p = 7) → x ^ 2 + 1 = p ^ j.val → j.val = 0 := by decide

/-- **Motor 1 (Equivalencia exacta `x^2 = 1 ↔ x = ±1` y espectro completo de cuadrados en `ZMod 9`):** -/
theorem motor_1_equivalencia_y_clasificacion_cuadrados_mod9 :
    (∀ x : R, x ^ 2 = 1 ↔ (x = 1 ∨ x = -1)) ∧
    (∀ x : R, x ^ 2 = 0 ∨ x ^ 2 = 1 ∨ x ^ 2 = 4 ∨ x ^ 2 = 7) := by
  decide

/-- **Motor 2 (Puente completo al filtro `3 ∣ h` y clase `3 mod 6` de la Sección 8.104):** -/
theorem motor_2_puente_filtro_3_divide_h_SC10
    (p q r x : ℤ) (h b c : ℕ)
    (hp : (p : R) = 4 ∨ (p : R) = 7)
    (hq : (q : R) = 1 ∨ (q : R) = -1)
    (hr : (r : R) = 1 ∨ (r : R) = -1)
    (eqn : x ^ 2 + r ^ (4 * c) = p ^ h * q ^ (2 * b)) :
    (3 ∣ h) ∧ (∀ k e : ℕ, h = k + 2 * e → k % 2 = 1 → (k + 2 * e) % 6 = 3) := by
  have he := congrArg (Int.castRingHom R) eqn
  simp only [map_add, map_mul, map_pow, Int.coe_castRingHom] at he
  have hc : 4 * c = 2 * (2 * c) := by omega
  rw [hc, pow_mul, cuadrados _ hr, one_pow, pow_mul, cuadrados _ hq, one_pow, mul_one] at he
  have hd : h = 3 * (h / 3) + h % 3 := by omega
  have ph : (p : R) ^ h = (p : R) ^ (h % 3) := by
    calc
      _ = (p : R) ^ (3 * (h / 3) + h % 3) := congrArg (fun n : ℕ => (p : R) ^ n) hd
      _ = _ := by rw [pow_add, pow_mul, cubos_1372 _ hp, one_pow, one_mul]
  rw [ph] at he
  have hz := residuos_1372 (x : R) (p : R) ⟨h % 3, by omega⟩ hp he
  change h % 3 = 0 at hz
  refine ⟨by omega, ?_⟩
  intro k e hke hk
  omega

/-- **Motor 3 (Estructura del grupo de unidades `(ZMod 9)ˣ` de orden `6` y elementos de orden `3`):** -/
theorem motor_3_estructura_unidades_ZMod9 :
    (∀ u : R, (u = 1 ∨ u = 2 ∨ u = 4 ∨ u = 5 ∨ u = 7 ∨ u = 8) →
      u ^ 6 = 1 ∧ (u ^ 2 = 1 ∨ u ^ 2 = 4 ∨ u ^ 2 = 7) ∧ (u ^ 3 = 1 ∨ u ^ 3 = -1)) ∧
    (∀ p : R, (p = 4 ∨ p = 7) → p ≠ 1 ∧ p ^ 2 ≠ 1 ∧ p ^ 3 = 1) := by
  decide

/-- **Motor 4 (Testigo concreto `181` de la Sección 8.104 y contraejemplos de necesidad):** -/
theorem motor_4_testigo_181_y_necesidad :
    ((70 ^ 2 : ℕ) % 181 = 13 ∧ (13 : R) = 4 ∧ (17 : R) = -1 ∧ (181 : R) = 1) ∧
    (((2 : R) ^ 2 = 4 ∧ (2 : R) ^ 2 ≠ 1) ∧ ((4 : R) ^ 2 = 7 ∧ (4 : R) ^ 2 ≠ 1)) ∧
    ((0 : ℤ) ^ 2 + (1 : ℤ) ^ (4 * 1) = (1 : ℤ) ^ 1 * (1 : ℤ) ^ (2 * 1) ∧ ¬ (3 ∣ (1 : ℕ))) := by
  decide

/-- **Teorema Maestro del Paquete #155 (Teorema #1372 de MILO):** -/
theorem teorema_maestro_1372 :
    (∀ x : R, x = 1 ∨ x = -1 → x ^ 2 = 1) ∧
    ((∀ x : R, x ^ 2 = 1 ↔ (x = 1 ∨ x = -1)) ∧
      (∀ x : R, x ^ 2 = 0 ∨ x ^ 2 = 1 ∨ x ^ 2 = 4 ∨ x ^ 2 = 7)) ∧
    (∀ p q r x : ℤ, ∀ h b c : ℕ,
      ((p : R) = 4 ∨ (p : R) = 7) →
      ((q : R) = 1 ∨ (q : R) = -1) →
      ((r : R) = 1 ∨ (r : R) = -1) →
      x ^ 2 + r ^ (4 * c) = p ^ h * q ^ (2 * b) →
      (3 ∣ h) ∧ (∀ k e : ℕ, h = k + 2 * e → k % 2 = 1 → (k + 2 * e) % 6 = 3)) ∧
    ((∀ u : R, (u = 1 ∨ u = 2 ∨ u = 4 ∨ u = 5 ∨ u = 7 ∨ u = 8) →
      u ^ 6 = 1 ∧ (u ^ 2 = 1 ∨ u ^ 2 = 4 ∨ u ^ 2 = 7) ∧ (u ^ 3 = 1 ∨ u ^ 3 = -1)) ∧
      (∀ p : R, (p = 4 ∨ p = 7) → p ≠ 1 ∧ p ^ 2 ≠ 1 ∧ p ^ 3 = 1)) ∧
    (((70 ^ 2 : ℕ) % 181 = 13 ∧ (13 : R) = 4 ∧ (17 : R) = -1 ∧ (181 : R) = 1) ∧
      (((2 : R) ^ 2 = 4 ∧ (2 : R) ^ 2 ≠ 1) ∧ ((4 : R) ^ 2 = 7 ∧ (4 : R) ^ 2 ≠ 1)) ∧
      ((0 : ℤ) ^ 2 + (1 : ℤ) ^ (4 * 1) = (1 : ℤ) ^ 1 * (1 : ℤ) ^ (2 * 1) ∧ ¬ (3 ∣ (1 : ℕ)))) := by
  exact ⟨cuadrados,
         motor_1_equivalencia_y_clasificacion_cuadrados_mod9,
         motor_2_puente_filtro_3_divide_h_SC10,
         motor_3_estructura_unidades_ZMod9,
         motor_4_testigo_181_y_necesidad⟩

#print axioms motor_1_equivalencia_y_clasificacion_cuadrados_mod9
#print axioms motor_2_puente_filtro_3_divide_h_SC10
#print axioms motor_3_estructura_unidades_ZMod9
#print axioms motor_4_testigo_181_y_necesidad
#print axioms teorema_maestro_1372

end MILO.SC10Mod9.Verificado1372
