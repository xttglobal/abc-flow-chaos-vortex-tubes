/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State48
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box48 : Fin 2 → JetChecker.Box := ![![⟨(-128226451 : ℚ) / 576460752303423488, (128226331 : ℚ) / 576460752303423488⟩, ⟨(-53715209 : ℚ) / 1152921504606846976, (53715203 : ℚ) / 1152921504606846976⟩, ⟨(-22467701 : ℚ) / 576460752303423488, (11233851 : ℚ) / 288230376151711744⟩], ![⟨(-1591715565 : ℚ) / 72057594037927936, (12733724435 : ℚ) / 576460752303423488⟩, ⟨(-1706520701 : ℚ) / 1152921504606846976, (213315087 : ℚ) / 144115188075855872⟩, ⟨(-936693325 : ℚ) / 1152921504606846976, (936693325 : ℚ) / 1152921504606846976⟩]]

def state48 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state48, box48⟩

end ABCFlow.Leg2Tangent.Q1
