/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State35
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box35 : Fin 2 → JetChecker.Box := ![![⟨(-3588529 : ℚ) / 288230376151711744, (7177057 : ℚ) / 576460752303423488⟩, ⟨(-6163697 : ℚ) / 1152921504606846976, (3081849 : ℚ) / 576460752303423488⟩, ⟨(-2251855 : ℚ) / 1152921504606846976, (1125927 : ℚ) / 576460752303423488⟩], ![⟨(-2590648225 : ℚ) / 1152921504606846976, (647662047 : ℚ) / 288230376151711744⟩, ⟨(-116395003 : ℚ) / 144115188075855872, (232790003 : ℚ) / 288230376151711744⟩, ⟨(-220578835 : ℚ) / 1152921504606846976, (220578833 : ℚ) / 1152921504606846976⟩]]

def state35 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state35, box35⟩

end ABCFlow.Leg2Tangent.Q3
