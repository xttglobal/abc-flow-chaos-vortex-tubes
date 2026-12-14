/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State62
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box62 : Fin 2 → JetChecker.Box := ![![⟨(-4039566017 : ℚ) / 576460752303423488, (8079129677 : ℚ) / 1152921504606846976⟩, ⟨(-608883033 : ℚ) / 144115188075855872, (4871064257 : ℚ) / 1152921504606846976⟩, ⟨(-177559471 : ℚ) / 36028797018963968, (177559471 : ℚ) / 36028797018963968⟩], ![⟨(-97040401583 : ℚ) / 576460752303423488, (24260100503 : ℚ) / 144115188075855872⟩, ⟨(-5309535257 : ℚ) / 144115188075855872, (42476282059 : ℚ) / 1152921504606846976⟩, ⟨(-48864453291 : ℚ) / 1152921504606846976, (24432226647 : ℚ) / 576460752303423488⟩]]

def state62 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state62, box62⟩

end ABCFlow.N0ReturnTangent.Q2
