/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State67
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box67 : Fin 2 → JetChecker.Box := ![![⟨(-663599799 : ℚ) / 72057594037927936, (10617596353 : ℚ) / 1152921504606846976⟩, ⟨(-5966958825 : ℚ) / 576460752303423488, (11933917645 : ℚ) / 1152921504606846976⟩, ⟨(-2701128997 : ℚ) / 288230376151711744, (1350564499 : ℚ) / 144115188075855872⟩], ![⟨(-190321374021 : ℚ) / 1152921504606846976, (23790171937 : ℚ) / 144115188075855872⟩, ⟨(-27334829849 : ℚ) / 288230376151711744, (54669659703 : ℚ) / 576460752303423488⟩, ⟨(-98404217145 : ℚ) / 1152921504606846976, (98404217145 : ℚ) / 1152921504606846976⟩]]

def state67 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state67, box67⟩

end ABCFlow.Leg3Tangent.Q0
