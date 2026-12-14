/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.DoubletonClosingLocalization
import ABCFlow.CoreIOriginalBoxField
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.KAMCoreIOriginalBox
open KAM DoubletonClosingLocalization QuadraticDoubleton QuadraticStepCertificate
def localizationRows : Fin 2 → RationalVector := ![![(-811956863810435631964669397590590277151326093251468233862020908397698744320000000000000000000 : ℚ) / 148738117930556979800080477312586576108314260673435883078441281790955097640322065016621688361, (-2367364668806629778271534769507226843237303241184539578656434556808535736320000000000000000000 : ℚ) / 148738117930556979800080477312586576108314260673435883078441281790955097640322065016621688361, (31625710706600288635810467659745772248165490007579033600000000000000000000000000000000000000 : ℚ) / 21248302561508139971440068187512368015473465810490840439777325970136442520046009288088812623], ![(-1316543946434928308772564624543793225414272592991757388551134877392568320000000000000000000 : ℚ) / 2520985049670457284747126734111636883191767130058235306414259013406018604073255339264774379, (-3838553207368212935142400111263320233045715070851481600000000000000000000000000000000000000 : ℚ) / 2520985049670457284747126734111636883191767130058235306414259013406018604073255339264774379, (-5731817601654512685420696564181967325401038100313526193356984399052144640000000000000000000 : ℚ) / 360140721381493897821018104873090983313109590008319329487751287629431229153322191323539197]]
def localizationFieldCenter : RationalVector := ![(71498006900297294721 : ℚ) / 36893488147419103232, (-24522329920852245871 : ℚ) / 36893488147419103232, (38379093 : ℚ) / 18446744073709551616]
def localizationDeck (j : Fin 2) : RationalInterval :=
  (RationalInterval.point (2*localizationRows j 0)).mul TrigInterval.piBounds

theorem localization_rows (j k : Fin 2) :
    rowValue (localizationRows j) (state104.frame k)-
      rowValue (localizationRows j) (state0.frame k)=if k=j then 1 else 0 := by
  fin_cases j <;> fin_cases k <;>
    norm_num [localizationRows,rowValue,state104,state0,Fin.sum_univ_three,Matrix.cons_val_two,Matrix.vecHead,Matrix.vecTail]

theorem localization_annihilates (j : Fin 2) :
    rowValue (localizationRows j) localizationFieldCenter=0 := by
  fin_cases j <;> norm_num [localizationRows,localizationFieldCenter,rowValue,Fin.sum_univ_three,Matrix.cons_val_two,Matrix.vecHead,Matrix.vecTail]

theorem localization_gate (j : Fin 2) :
    (localization state0 state104 (localizationRows j) localizationFieldCenter
      fieldBox delta (localizationDeck j)).Included (smallState0.parameters j) := by
  fin_cases j <;> decide +kernel

theorem localization_deck_mem (j : Fin 2) :
    rationalRow (localizationRows j) (deck (winding .i)) ∈ localizationDeck j := by
  have h := RationalInterval.mul_mem
    (RationalInterval.mem_point (2*localizationRows j 0)) TrigInterval.pi_mem
  convert h using 1 <;>
    simp [localizationDeck,rationalRow_apply,deck,winding,Fin.sum_univ_three,Matrix.cons_val_two,Matrix.vecHead,Matrix.vecTail] <;> ring

/-- Every actual closing orbit in the original source box and time window
belongs to the smaller source box. Only the full-box C0 trace is consumed. -/
theorem closing_localizes (v : Plane) (hv : ∀ j, v j ∈ state0.parameters j)
    (t : ℝ) (ht : |t-(centerTime:ℝ)|≤(delta:ℝ))
    (hc : coverFlow t (start v)=start v+deck (winding .i)) :
    ∀ j, v j ∈ smallState0.parameters j := by
  intro j
  exact RationalInterval.mem_of_included (localization_gate j)
    (parameter_mem state0 state104 (localizationRows j) localizationFieldCenter j
      (localization_rows j) (localization_annihilates j) (initial_mem v hv)
      (final_mem v hv) (by norm_num [delta]) (field_mem v hv) ht hc
      (localization_deck_mem j))

theorem original_closing_in_small_box (m : Plane) (hm : ∀ j, m j ∈ sourceBox j)
    (t : ℝ) (ht : |t-(centerTime:ℝ)|≤(delta:ℝ))
    (hc : coverFlow t (Real.pi • chart .i m)=Real.pi • chart .i m+deck (winding .i)) :
    ∀ j, m j ∈ smallSourceBox j := by
  obtain ⟨v,hv,rfl⟩ := source_preimage m hm
  have hh := closing_localizes v hv t ht hc
  intro j
  have hj := hh j
  fin_cases j <;>
    norm_num [param,originalCenter,originalRadius,smallSourceBox,smallState0,
      RationalInterval.Mem] at hj ⊢ <;> constructor <;> linarith [hj.1,hj.2]

end ABCFlow.KAMCoreIOriginalBox
