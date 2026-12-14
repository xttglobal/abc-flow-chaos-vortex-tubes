/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State22
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box22 : Fin 2 → JetChecker.Box := ![![⟨(-210373 : ℚ) / 288230376151711744, (420753 : ℚ) / 576460752303423488⟩, ⟨(-682117 : ℚ) / 1152921504606846976, (682115 : ℚ) / 1152921504606846976⟩, ⟨(-67125 : ℚ) / 576460752303423488, (67125 : ℚ) / 576460752303423488⟩], ![⟨(-221624191 : ℚ) / 1152921504606846976, (55406049 : ℚ) / 288230376151711744⟩, ⟨(-179832081 : ℚ) / 1152921504606846976, (89916043 : ℚ) / 576460752303423488⟩, ⟨(-4131129 : ℚ) / 144115188075855872, (4131129 : ℚ) / 144115188075855872⟩]]

def state22 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state22, box22⟩

end ABCFlow.Leg3Tangent.Q1
