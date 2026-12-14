/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State67
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box67 : Fin 2 → JetChecker.Box := ![![⟨(-12500582881 : ℚ) / 1152921504606846976, (12500585573 : ℚ) / 1152921504606846976⟩, ⟨(-1644628425 : ℚ) / 144115188075855872, (6578513705 : ℚ) / 576460752303423488⟩, ⟨(-11180921177 : ℚ) / 1152921504606846976, (5590460589 : ℚ) / 576460752303423488⟩], ![⟨(-115768577921 : ℚ) / 576460752303423488, (115768576199 : ℚ) / 576460752303423488⟩, ⟨(-13924338507 : ℚ) / 144115188075855872, (6962169253 : ℚ) / 72057594037927936⟩, ⟨(-94229306107 : ℚ) / 1152921504606846976, (47114653053 : ℚ) / 576460752303423488⟩]]

def state67 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state67, box67⟩

end ABCFlow.Leg4Tangent.Q1
