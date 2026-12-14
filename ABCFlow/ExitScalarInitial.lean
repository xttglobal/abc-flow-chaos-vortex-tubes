/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ExitScalarAssembly
import ABCFlow.ExitCornerReducedStep0
import ABCFlow.ExitAdjacentReducedStep0

/-! Exact source parameters and unchanged-remainder reanchoring for the
ten original closed right-face cells that require position refinement. -/
set_option autoImplicit false
set_option maxRecDepth 100000
noncomputable section
namespace ABCFlow.ExitScalarInitial
open Set ScalarPositionStep QuadraticDoubleton

def parameters (g : ℚ) (v : Plane) : Plane := ![0,v 1+3/4-(g:ℝ)]

theorem original_cell {v : Plane} (hv : v 0 = 1) (ht : v 1 ∈ Icc (-1:ℝ) (-1/2)) :
    v ∈ SourceGrid.cell N0Return.grid N0ReturnQuarter0.kq := by
  intro j
  fin_cases j
  · change RationalInterval.Mem _ _
    norm_num [RationalInterval.Mem,SourceGrid.interval,SourceGrid.center,SourceGrid.radius,
      N0Return.grid,N0ReturnQuarter0.kq,N0Return.quarter,SourceGrid.quarterIndex,hv]
  · change RationalInterval.Mem _ _
    norm_num [RationalInterval.Mem,SourceGrid.interval,SourceGrid.center,SourceGrid.radius,
      N0Return.grid,N0ReturnQuarter0.kq,N0Return.quarter,SourceGrid.quarterIndex]
    constructor <;> linarith [ht.1,ht.2]

theorem offsets_eq (g : ℚ) {v : Plane} (hv : v 0 = 1) :
    SourceGrid.offsets N0Return.grid N0ReturnQuarter0.kq v =
      fun j => parameters g v j+(![1,g] j : ℝ) := by
  ext j
  fin_cases j <;> norm_num [SourceGrid.offsets,SourceGrid.parameterCenter,
    SourceGrid.center,N0Return.grid,N0ReturnQuarter0.kq,N0Return.quarter,
    SourceGrid.quarterIndex,parameters,hv] <;> ring

theorem corner_reanchor : ExitCornerReduced.state0 =
    freezeFirst (reanchor N0ReturnTrace.Q0.state64 ![1,-15/64]
      ExitCornerReduced.state0.parameters) := by
  unfold ExitCornerReduced.state0
  dsimp only [freezeFirst,reanchor]
  congr 1
  all_goals
    ext i j
    fin_cases i
    all_goals try fin_cases j
    all_goals norm_num [freezeFirst,reanchor,parameterPoint,shiftedLinear,rationalCombination,
      rationalMonomials,ExitCornerReduced.state0,N0ReturnTrace.Q0.state64,
      Fin.sum_univ_succ,Pi.smul_apply,smul_eq_mul,Matrix.vecHead,Matrix.vecTail,
      Matrix.cons_val_zero,Matrix.cons_val_one,Matrix.cons_val_two,Matrix.cons_val_fin_one]

theorem adjacent_reanchor : ExitAdjacentReduced.state0 =
    freezeFirst (reanchor N0ReturnTrace.Q0.state64 ![1,-5/64]
      ExitAdjacentReduced.state0.parameters) := by
  unfold ExitAdjacentReduced.state0
  dsimp only [freezeFirst,reanchor]
  congr 1
  all_goals
    ext i j
    fin_cases i
    all_goals try fin_cases j
    all_goals norm_num [freezeFirst,reanchor,parameterPoint,shiftedLinear,rationalCombination,
      rationalMonomials,ExitAdjacentReduced.state0,N0ReturnTrace.Q0.state64,
      Fin.sum_univ_succ,Pi.smul_apply,smul_eq_mul,Matrix.vecHead,Matrix.vecTail,
      Matrix.cons_val_zero,Matrix.cons_val_one,Matrix.cons_val_two,Matrix.cons_val_fin_one]

end ABCFlow.ExitScalarInitial
