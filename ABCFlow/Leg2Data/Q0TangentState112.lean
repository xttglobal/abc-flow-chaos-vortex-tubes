/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State112
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box112 : Fin 2 → JetChecker.Box := ![![⟨(-340193669393 : ℚ) / 1152921504606846976, (85048417273 : ℚ) / 288230376151711744⟩, ⟨(-423815848359 : ℚ) / 1152921504606846976, (423815848351 : ℚ) / 1152921504606846976⟩, ⟨(-172321088777 : ℚ) / 576460752303423488, (344642177563 : ℚ) / 1152921504606846976⟩], ![⟨(-2631160678817 : ℚ) / 1152921504606846976, (1315580339519 : ℚ) / 576460752303423488⟩, ⟨(-2970949921377 : ℚ) / 1152921504606846976, (742737480339 : ℚ) / 288230376151711744⟩, ⟨(-292575809039 : ℚ) / 144115188075855872, (2340606472341 : ℚ) / 1152921504606846976⟩]]

def state112 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state112, box112⟩

end ABCFlow.Leg2Tangent.Q0
