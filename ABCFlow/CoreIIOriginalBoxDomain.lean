/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIC0.Family.Source
import ABCFlow.KAMCoreIIPrecise.Column0.Consumer
import ABCFlow.KAMCoreIIPrecise.Column1.Consumer
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.KAMCoreIIOriginalBox
open KAM
def sourceBox : Fin 2 → RationalInterval := ![⟨(-5554064620226842433001 : ℚ) / 9444732965739290427392, (-5554062731280249285143 : ℚ) / 9444732965739290427392⟩, ⟨(5913566084515532139031 : ℚ) / 9444732965739290427392, (5913567973462125286889 : ℚ) / 9444732965739290427392⟩]
def parameters : Fin 2 → RationalInterval := ![⟨(-188894655330197 : ℚ) / 4865392640, (944473316496873 : ℚ) / 24326963200⟩, ⟨(-944473354245609 : ℚ) / 65445822464, (944473238902249 : ℚ) / 65445822464⟩]
def state0 : Doubleton 2 := { KAMCoreIIC0.Family.state0 with
  parameters := parameters
  remainderBox := ![⟨(-308023739268365401681 : ℚ) / 37778931862957161709568000000000000000000, (308023739268365401681 : ℚ) / 37778931862957161709568000000000000000000⟩, ⟨(-5554064620226842433001 : ℚ) / 1888946593147858085478400000000000000000000, (5554064620226842433001 : ℚ) / 1888946593147858085478400000000000000000000⟩, ⟨(-5913567973462125286889 : ℚ) / 1888946593147858085478400000000000000000000, (5913567973462125286889 : ℚ) / 1888946593147858085478400000000000000000000⟩] }

theorem initial_mem (v : Plane) (hv : ∀ j, v j ∈ parameters j) :
    state0.MemAt v (coreIIStart v) := by
  have h := DoubletonPiSource.mem state0 KAMCoreIIC0.Family.sourceCenter KAMCoreIIC0.Family.sourceFrame KAMCoreIIC0.Family.piHat
    (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by intro i; fin_cases i <;> decide +kernel) hv
  have he : coreIIStart v = Real.pi • (rationalVector KAMCoreIIC0.Family.sourceCenter +
      affineCombination KAMCoreIIC0.Family.sourceFrame v) := by
    ext i
    fin_cases i <;> norm_num [coreIIStart,chart_ii,coreIIParam,intervalParam,
      recordedFixedA,recordedFixedB,sectionC,KAMCoreIIC0.Family.sourceCenter,KAMCoreIIC0.Family.sourceFrame,
      affineCombination,rationalVector,Fin.sum_univ_two,Fin.ext_iff] <;> ring
  rw [he]
  exact h

theorem domain_iff (v : Plane) :
    (∀ j, v j ∈ parameters j) ↔ (∀ j, coreIIParam v j ∈ sourceBox j) := by
  constructor
  · intro hv j
    have h := hv j
    fin_cases j <;>
      norm_num [parameters,sourceBox,coreIIParam,intervalParam,recordedFixedA,recordedFixedB,
        RationalInterval.Mem] at h ⊢ <;> constructor <;> linarith [h.1,h.2]
  · intro hv j
    have h := hv j
    fin_cases j <;>
      norm_num [parameters,sourceBox,coreIIParam,intervalParam,recordedFixedA,recordedFixedB,
        RationalInterval.Mem] at h ⊢ <;> constructor <;> linarith [h.1,h.2]

theorem source_preimage (m : Plane) (hm : ∀ j, m j ∈ sourceBox j) :
    ∃ v : Plane, (∀ j, v j ∈ parameters j) ∧ coreIIParam v = m := by
  let v : Plane := ![
    (2*m 0-((recordedFixedA .ii).lo:ℝ)-(recordedFixedA .ii).hi)/
      (((recordedFixedA .ii).hi:ℝ)-(recordedFixedA .ii).lo),
    (2*m 1-((recordedFixedB .ii).lo:ℝ)-(recordedFixedB .ii).hi)/
      (((recordedFixedB .ii).hi:ℝ)-(recordedFixedB .ii).lo)]
  have he : coreIIParam v = m := by
    ext j
    fin_cases j <;> norm_num [v,coreIIParam,intervalParam,recordedFixedA,recordedFixedB] <;> ring
  exact ⟨v,(domain_iff v).mpr (by rw [he]; exact hm),he⟩
end ABCFlow.KAMCoreIIOriginalBox
