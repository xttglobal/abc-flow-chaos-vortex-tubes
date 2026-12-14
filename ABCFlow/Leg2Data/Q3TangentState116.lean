/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State116
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box116 : Fin 2 → JetChecker.Box := ![![⟨(-26564840477 : ℚ) / 36028797018963968, (425037447625 : ℚ) / 576460752303423488⟩, ⟨(-318805948073 : ℚ) / 576460752303423488, (637611896163 : ℚ) / 1152921504606846976⟩, ⟨(-310752916461 : ℚ) / 1152921504606846976, (155376458237 : ℚ) / 576460752303423488⟩], ![⟨(-1535673117663 : ℚ) / 288230376151711744, (6142692470043 : ℚ) / 1152921504606846976⟩, ⟨(-4429953871395 : ℚ) / 1152921504606846976, (276872116961 : ℚ) / 72057594037927936⟩, ⟨(-1059570003451 : ℚ) / 576460752303423488, (1059570003439 : ℚ) / 576460752303423488⟩]]

def state116 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state116, box116⟩

end ABCFlow.Leg2Tangent.Q3
