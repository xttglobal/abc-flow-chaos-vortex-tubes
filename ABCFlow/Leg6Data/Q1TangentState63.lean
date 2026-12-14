/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State63
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box63 : Fin 2 → JetChecker.Box := ![![⟨(-1338926785 : ℚ) / 576460752303423488, (83682923 : ℚ) / 36028797018963968⟩, ⟨(-151420897 : ℚ) / 1152921504606846976, (75710447 : ℚ) / 576460752303423488⟩, ⟨(-32139561 : ℚ) / 288230376151711744, (4017445 : ℚ) / 36028797018963968⟩], ![⟨(-19843176699 : ℚ) / 288230376151711744, (19843176657 : ℚ) / 288230376151711744⟩, ⟨(-3249633249 : ℚ) / 1152921504606846976, (406204157 : ℚ) / 144115188075855872⟩, ⟨(-345068585 : ℚ) / 144115188075855872, (1380274341 : ℚ) / 576460752303423488⟩]]

def state63 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state63, box63⟩

end ABCFlow.Leg6Tangent.Q1
