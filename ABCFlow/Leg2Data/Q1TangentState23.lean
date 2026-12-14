/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State23
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box23 : Fin 2 → JetChecker.Box := ![![⟨(-541263 : ℚ) / 576460752303423488, (270631 : ℚ) / 288230376151711744⟩, ⟨(-218421 : ℚ) / 288230376151711744, (873675 : ℚ) / 1152921504606846976⟩, ⟨(-167347 : ℚ) / 1152921504606846976, (167347 : ℚ) / 1152921504606846976⟩], ![⟨(-32962923 : ℚ) / 144115188075855872, (263703379 : ℚ) / 1152921504606846976⟩, ⟨(-212899115 : ℚ) / 1152921504606846976, (26612389 : ℚ) / 144115188075855872⟩, ⟨(-37710887 : ℚ) / 1152921504606846976, (4713861 : ℚ) / 144115188075855872⟩]]

def state23 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state23, box23⟩

end ABCFlow.Leg2Tangent.Q1
