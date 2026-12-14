/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State30
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box30 : Fin 2 → JetChecker.Box := ![![⟨(-31902497 : ℚ) / 1152921504606846976, (31902487 : ℚ) / 1152921504606846976⟩, ⟨(-10291599 : ℚ) / 576460752303423488, (20583189 : ℚ) / 1152921504606846976⟩, ⟨(-8800863 : ℚ) / 576460752303423488, (17601723 : ℚ) / 1152921504606846976⟩], ![⟨(-659909749 : ℚ) / 1152921504606846976, (82488719 : ℚ) / 144115188075855872⟩, ⟨(-60853195 : ℚ) / 144115188075855872, (121706389 : ℚ) / 288230376151711744⟩, ⟨(-448960877 : ℚ) / 1152921504606846976, (448960877 : ℚ) / 1152921504606846976⟩]]

def state30 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state30, box30⟩

end ABCFlow.Leg6Tangent.Q2
