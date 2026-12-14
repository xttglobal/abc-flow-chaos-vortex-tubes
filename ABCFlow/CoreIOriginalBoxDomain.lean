/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.DoubletonPiSource
import ABCFlow.DoubletonTangentSemantic
import ABCFlow.KAMFluxCoordinates
set_option autoImplicit false
set_option maxHeartbeats 32000000
set_option maxRecDepth 65536
noncomputable section
namespace ABCFlow.KAMCoreIOriginalBox
open KAM
def originalCenter : Fin 2 → ℚ := ![(-2822553080802465 : ℚ) / 324518553658426726783156020576256, (3525228354366175 : ℚ) / 9007199254740992]
def originalRadius : ℚ := (5764607523034235 : ℚ) / 576460752303423488
def sourceBox : Fin 2 → RationalInterval := ![⟨(-3245185536584270157938635418785 : ℚ) / 324518553658426726783156020576256, (3245185536584264512832473813855 : ℚ) / 324518553658426726783156020576256⟩, ⟨(219850007156400965 : ℚ) / 576460752303423488, (231379222202469435 : ℚ) / 576460752303423488⟩]
def centerTime : ℚ := (161763866049 : ℚ) / 50000000000
def delta : ℚ := (1 : ℚ) / 50
def sourceCenter : RationalVector := ![(-1 : ℚ) / 2, (-2822553080802465 : ℚ) / 324518553658426726783156020576256, (3525228354366175 : ℚ) / 9007199254740992]
def sourceFrame : Fin 2 → RationalVector := ![![(0 : ℚ) / 1, (5764607523034235 : ℚ) / 576460752303423488, (0 : ℚ) / 1], ![(0 : ℚ) / 1, (0 : ℚ) / 1, (5764607523034235 : ℚ) / 576460752303423488]]
def piHat : ℚ := (628318530717958647693 : ℚ) / 200000000000000000000
def param (v : Plane) : Plane := fun j => (originalCenter j : ℝ)+(originalRadius:ℝ)*v j
def start (v : Plane) : Space := Real.pi • chart .i (param v)
def state0 : Doubleton 2 := {
     center := ![(-628318530717958647693 : ℚ) / 400000000000000000000, (-354692480920650484422219746132192649 : ℚ) / 12980742146337069071326240823050240000000000000000000, (88598652002425693593300351805639371 : ℚ) / 72057594037927936000000000000000000],
     frame := ![![(0 : ℚ) / 1, (724401945807712299318620741748553971 : ℚ) / 23058430092136939520000000000000000000, (0 : ℚ) / 1], ![(0 : ℚ) / 1, (0 : ℚ) / 1, (724401945807712299318620741748553971 : ℚ) / 23058430092136939520000000000000000000]],
     parameters := ![⟨(-1 : ℚ) / 1, (1 : ℚ) / 1⟩, ⟨(-1 : ℚ) / 1, (1 : ℚ) / 1⟩],
     remainderFrame := ![![(1 : ℚ) / 1, (0 : ℚ) / 1, (0 : ℚ) / 1], ![(0 : ℚ) / 1, (1 : ℚ) / 1, (0 : ℚ) / 1], ![(0 : ℚ) / 1, (0 : ℚ) / 1, (1 : ℚ) / 1]],
     remainderBox := ![⟨(-1 : ℚ) / 400000000000000000000, (1 : ℚ) / 400000000000000000000⟩, ⟨(-649037107316854031587727083757 : ℚ) / 12980742146337069071326240823050240000000000000000000, (649037107316854031587727083757 : ℚ) / 12980742146337069071326240823050240000000000000000000⟩, ⟨(-46275844440493887 : ℚ) / 23058430092136939520000000000000000000, (46275844440493887 : ℚ) / 23058430092136939520000000000000000000⟩] }

theorem initial_mem (v : Plane) (hv : ∀ j, v j ∈ state0.parameters j) :
    state0.MemAt v (start v) := by
  have h := DoubletonPiSource.mem state0 sourceCenter sourceFrame piHat
    (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by intro i; fin_cases i <;> decide +kernel) hv
  have he : start v = Real.pi • (rationalVector sourceCenter+affineCombination sourceFrame v) := by
    ext i
    fin_cases i <;> norm_num [start,param,chart_i,sourceCenter,sourceFrame,originalCenter,
      originalRadius,rationalVector,affineCombination,Fin.sum_univ_two,Fin.ext_iff] <;> ring
  rw [he]
  exact h

theorem source_preimage (m : Plane) (hm : ∀ j, m j ∈ sourceBox j) :
    ∃ v : Plane, (∀ j, v j ∈ state0.parameters j) ∧ param v=m := by
  let v : Plane := fun j => (m j-(originalCenter j:ℝ))/(originalRadius:ℝ)
  have he : param v=m := by
    ext j
    norm_num [param,v,originalRadius]
    ring
  refine ⟨v,?_,he⟩
  intro j
  have hh := hm j
  fin_cases j <;> norm_num [sourceBox,state0,v,originalCenter,originalRadius,RationalInterval.Mem] at hh ⊢ <;>
    constructor <;> linarith [hh.1,hh.2]

def smallState0 : Doubleton 2 := {
     center := ![(-628318530717958647693 : ℚ) / 400000000000000000000, (-354692480920650484422219746132192649 : ℚ) / 12980742146337069071326240823050240000000000000000000, (88598652002425693593300351805639371 : ℚ) / 72057594037927936000000000000000000],
     frame := ![![(0 : ℚ) / 1, (724401945807712299318620741748553971 : ℚ) / 23058430092136939520000000000000000000, (0 : ℚ) / 1], ![(0 : ℚ) / 1, (0 : ℚ) / 1, (724401945807712299318620741748553971 : ℚ) / 23058430092136939520000000000000000000]],
     parameters := ![⟨(-3 : ℚ) / 5, (3 : ℚ) / 5⟩, ⟨(-3 : ℚ) / 5, (3 : ℚ) / 5⟩],
     remainderFrame := ![![(1 : ℚ) / 1, (0 : ℚ) / 1, (0 : ℚ) / 1], ![(0 : ℚ) / 1, (1 : ℚ) / 1, (0 : ℚ) / 1], ![(0 : ℚ) / 1, (0 : ℚ) / 1, (1 : ℚ) / 1]],
     remainderBox := ![⟨(-1 : ℚ) / 400000000000000000000, (1 : ℚ) / 400000000000000000000⟩, ⟨(-649037107316854031587727083757 : ℚ) / 12980742146337069071326240823050240000000000000000000, (649037107316854031587727083757 : ℚ) / 12980742146337069071326240823050240000000000000000000⟩, ⟨(-46275844440493887 : ℚ) / 23058430092136939520000000000000000000, (46275844440493887 : ℚ) / 23058430092136939520000000000000000000⟩] }
theorem small_initial_mem (v : Plane) (hv : ∀ j, v j ∈ smallState0.parameters j) :
    smallState0.MemAt v (start v) := by
  have hh := initial_mem v (fun j => RationalInterval.mem_of_included
    (by fin_cases j <;> decide +kernel) (hv j))
  obtain ⟨_,η,hη,he⟩ := hh
  exact ⟨hv,η,hη,he⟩
end ABCFlow.KAMCoreIOriginalBox
