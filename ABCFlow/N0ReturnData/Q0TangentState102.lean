/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State102
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box102 : Fin 2 → JetChecker.Box := ![![⟨(-288986847155 : ℚ) / 576460752303423488, (288986847065 : ℚ) / 576460752303423488⟩, ⟨(-181312538829 : ℚ) / 1152921504606846976, (181312538837 : ℚ) / 1152921504606846976⟩, ⟨(-37816162289 : ℚ) / 576460752303423488, (37816162287 : ℚ) / 576460752303423488⟩], ![⟨(-1137160808215 : ℚ) / 288230376151711744, (4548643233603 : ℚ) / 1152921504606846976⟩, ⟨(-1237716052369 : ℚ) / 1152921504606846976, (1237716052371 : ℚ) / 1152921504606846976⟩, ⟨(-60905217213 : ℚ) / 144115188075855872, (487241737707 : ℚ) / 1152921504606846976⟩]]

def state102 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state102, box102⟩

end ABCFlow.N0ReturnTangent.Q0
