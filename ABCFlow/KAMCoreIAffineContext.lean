/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIScaledAffineBlock0

import ABCFlow.KAMCoreIExactQuarter

set_option autoImplicit false

set_option maxRecDepth 65536

set_option maxHeartbeats 4000000

set_option linter.unusedSimpArgs false

noncomputable section

namespace ABCFlow.KAM.CoreIAffineQuarter

open CoreIAffine CoreIAffineScaled CoreIExactQuarter

open scoped BigOperators

def C (x : Fin dimension → ℝ) : Context := ⟨![![v0 x, v1 x, v2 x], ![v3 x, v4 x, v5 x], ![v6 x, v7 x, v8 x]], ![![v12 x, v16 x, v20 x], ![v24 x, v28 x, v32 x], ![v36 x, v40 x, v44 x]], ![![![v45 x, v46 x, v47 x], ![v48 x, v49 x, v50 x], ![v51 x, v52 x, v53 x]], ![![v48 x, v49 x, v50 x], ![v54 x, v55 x, v56 x], ![v57 x, v58 x, v59 x]], ![![v51 x, v52 x, v53 x], ![v57 x, v58 x, v59 x], ![v60 x, v61 x, v62 x]]], ![![![![v63 x, v64 x, v65 x], ![v66 x, v67 x, v68 x], ![v69 x, v70 x, v71 x]], ![![v66 x, v67 x, v68 x], ![v72 x, v73 x, v74 x], ![v75 x, v76 x, v77 x]], ![![v69 x, v70 x, v71 x], ![v75 x, v76 x, v77 x], ![v78 x, v79 x, v80 x]]], ![![![v66 x, v67 x, v68 x], ![v72 x, v73 x, v74 x], ![v75 x, v76 x, v77 x]], ![![v72 x, v73 x, v74 x], ![v81 x, v82 x, v83 x], ![v84 x, v85 x, v86 x]], ![![v75 x, v76 x, v77 x], ![v84 x, v85 x, v86 x], ![v87 x, v88 x, v89 x]]], ![![![v69 x, v70 x, v71 x], ![v75 x, v76 x, v77 x], ![v78 x, v79 x, v80 x]], ![![v75 x, v76 x, v77 x], ![v84 x, v85 x, v86 x], ![v87 x, v88 x, v89 x]], ![![v78 x, v79 x, v80 x], ![v87 x, v88 x, v89 x], ![v90 x, v91 x, v92 x]]]]⟩

theorem context_A (b t : ℝ) :
    (C (actualInput b t)).A = (CoreIExactQuarter.actual t (chart .i ![0,b])).A := by
  funext a i
  fin_cases a <;> fin_cases i
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl

theorem context_H (b t : ℝ) :
    (C (actualInput b t)).H = (CoreIExactQuarter.actual t (chart .i ![0,b])).H := by
  funext a b i
  fin_cases a <;> fin_cases b <;> fin_cases i
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl
  · exact congrFun (hessian_swap t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 1)) 0
  · exact congrFun (hessian_swap t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 1)) 1
  · exact congrFun (hessian_swap t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 1)) 2
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl
  · exact congrFun (hessian_swap t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 2)) 0
  · exact congrFun (hessian_swap t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 2)) 1
  · exact congrFun (hessian_swap t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 2)) 2
  · exact congrFun (hessian_swap t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2)) 0
  · exact congrFun (hessian_swap t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2)) 1
  · exact congrFun (hessian_swap t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2)) 2
  · rfl
  · rfl
  · rfl

theorem context_K (b t : ℝ) :
    (C (actualInput b t)).K = (CoreIExactQuarter.actual t (chart .i ![0,b])).K := by
  funext a b c i
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases i
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl
  · exact congrFun (cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 1)) 0
  · exact congrFun (cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 1)) 1
  · exact congrFun (cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 1)) 2
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl
  · exact congrFun (cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 2)) 0
  · exact congrFun (cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 2)) 1
  · exact congrFun (cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 2)) 2
  · exact congrFun (cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2)) 0
  · exact congrFun (cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2)) 1
  · exact congrFun (cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2)) 2
  · rfl
  · rfl
  · rfl
  · exact congrFun ((cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 1)).trans (cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 0))) 0
  · exact congrFun ((cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 1)).trans (cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 0))) 1
  · exact congrFun ((cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 1)).trans (cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 0))) 2
  · exact congrFun (cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 1)) 0
  · exact congrFun (cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 1)) 1
  · exact congrFun (cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 1)) 2
  · exact congrFun (cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2)) 0
  · exact congrFun (cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2)) 1
  · exact congrFun (cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2)) 2
  · exact congrFun ((cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 1)).trans (cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 1))) 0
  · exact congrFun ((cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 1)).trans (cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 1))) 1
  · exact congrFun ((cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 1)).trans (cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 1))) 2
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl
  · exact congrFun ((cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2)).trans (cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 2))) 0
  · exact congrFun ((cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2)).trans (cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 2))) 1
  · exact congrFun ((cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2)).trans (cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 2))) 2
  · exact congrFun (cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2)) 0
  · exact congrFun (cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2)) 1
  · exact congrFun (cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2)) 2
  · rfl
  · rfl
  · rfl
  · exact congrFun ((cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 2)).trans (cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 2) (CoreIQuarterTensor.axis 0))) 0
  · exact congrFun ((cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 2)).trans (cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 2) (CoreIQuarterTensor.axis 0))) 1
  · exact congrFun ((cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 2)).trans (cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 2) (CoreIQuarterTensor.axis 0))) 2
  · exact congrFun ((cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2)).trans (cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 2) (CoreIQuarterTensor.axis 1))) 0
  · exact congrFun ((cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2)).trans (cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 2) (CoreIQuarterTensor.axis 1))) 1
  · exact congrFun ((cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2)).trans (cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 2) (CoreIQuarterTensor.axis 1))) 2
  · exact congrFun (cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 2) (CoreIQuarterTensor.axis 2)) 0
  · exact congrFun (cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 2) (CoreIQuarterTensor.axis 2)) 1
  · exact congrFun (cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 2) (CoreIQuarterTensor.axis 2)) 2
  · exact congrFun (((cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2)).trans (cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 2))).trans (cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2) (CoreIQuarterTensor.axis 0))) 0
  · exact congrFun (((cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2)).trans (cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 2))).trans (cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2) (CoreIQuarterTensor.axis 0))) 1
  · exact congrFun (((cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2)).trans (cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 2))).trans (cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2) (CoreIQuarterTensor.axis 0))) 2
  · exact congrFun ((cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2)).trans (cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2) (CoreIQuarterTensor.axis 1))) 0
  · exact congrFun ((cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2)).trans (cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2) (CoreIQuarterTensor.axis 1))) 1
  · exact congrFun ((cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2)).trans (cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2) (CoreIQuarterTensor.axis 1))) 2
  · exact congrFun (cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2) (CoreIQuarterTensor.axis 2)) 0
  · exact congrFun (cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2) (CoreIQuarterTensor.axis 2)) 1
  · exact congrFun (cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2) (CoreIQuarterTensor.axis 2)) 2
  · exact congrFun ((cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 2) (CoreIQuarterTensor.axis 2)).trans (cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 2) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 2))) 0
  · exact congrFun ((cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 2) (CoreIQuarterTensor.axis 2)).trans (cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 2) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 2))) 1
  · exact congrFun ((cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 2) (CoreIQuarterTensor.axis 2)).trans (cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 2) (CoreIQuarterTensor.axis 0) (CoreIQuarterTensor.axis 2))) 2
  · exact congrFun ((cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2) (CoreIQuarterTensor.axis 2)).trans (cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 2) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2))) 0
  · exact congrFun ((cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2) (CoreIQuarterTensor.axis 2)).trans (cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 2) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2))) 1
  · exact congrFun ((cubic_swap_first t (chart .i ![0,b]) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2) (CoreIQuarterTensor.axis 2)).trans (cubic_swap_last t (chart .i ![0,b]) (CoreIQuarterTensor.axis 2) (CoreIQuarterTensor.axis 1) (CoreIQuarterTensor.axis 2))) 2
  · rfl
  · rfl
  · rfl

theorem context_B (b t : ℝ) :
    (C (actualInput b t)).B = (CoreIExactQuarter.actual t (chart .i ![0,b])).B := by
  funext a i
  have hb := congrArg (fun M : Matrix (Fin 3) (Fin 3) ℝ => M i a)
    (CoreIQuarterTensor.backward_matrix t (chart .i ![0,b]))
  rw [Matrix.adjugate_fin_three] at hb
  fin_cases a <;> fin_cases i <;>
    simpa [C, CoreIExactQuarter.actual, actualInput, v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one,scaledSpatialMatrix,LinearMap.toMatrix'_apply,
      CoreIQuarterHigher.forward,CoreIQuarterHigher.backward,CoreIQuarterTensor.axis,
      sub_eq_add_neg,mul_comm,add_comm] using hb.symm

theorem context_actual (b t : ℝ) :
    C (actualInput b t) = CoreIExactQuarter.actual t (chart .i ![0,b]) := by
  cases h : C (actualInput b t)
  cases k : CoreIExactQuarter.actual t (chart .i ![0,b])
  have hA := context_A b t
  have hB := context_B b t
  have hH := context_H b t
  have hK := context_K b t
  simp only [h,k] at hA hB hH hK
  cases hA; cases hB; cases hH; cases hK
  rfl

end ABCFlow.KAM.CoreIAffineQuarter

