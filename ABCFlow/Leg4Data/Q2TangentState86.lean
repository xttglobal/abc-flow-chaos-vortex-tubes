/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State86
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box86 : Fin 2 → JetChecker.Box := ![![⟨(-25568770823 : ℚ) / 144115188075855872, (51137541667 : ℚ) / 288230376151711744⟩, ⟨(-72823101567 : ℚ) / 1152921504606846976, (36411550783 : ℚ) / 576460752303423488⟩, ⟨(-33229000593 : ℚ) / 576460752303423488, (33229000595 : ℚ) / 576460752303423488⟩], ![⟨(-1761101325725 : ℚ) / 1152921504606846976, (55034416435 : ℚ) / 36028797018963968⟩, ⟨(-297573684315 : ℚ) / 576460752303423488, (297573684319 : ℚ) / 576460752303423488⟩, ⟨(-135653198867 : ℚ) / 288230376151711744, (135653198865 : ℚ) / 288230376151711744⟩]]

def state86 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state86, box86⟩

end ABCFlow.Leg4Tangent.Q2
