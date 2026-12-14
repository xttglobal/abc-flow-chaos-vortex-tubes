/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State118
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box118 : Fin 2 → JetChecker.Box := ![![⟨(-689687754387 : ℚ) / 576460752303423488, (344843877125 : ℚ) / 288230376151711744⟩, ⟨(-428033717721 : ℚ) / 576460752303423488, (428033717721 : ℚ) / 576460752303423488⟩, ⟨(-325812746483 : ℚ) / 1152921504606846976, (325812746493 : ℚ) / 1152921504606846976⟩], ![⟨(-4885889525725 : ℚ) / 576460752303423488, (4885889525817 : ℚ) / 576460752303423488⟩, ⟨(-2953230863091 : ℚ) / 576460752303423488, (5906461726195 : ℚ) / 1152921504606846976⟩, ⟨(-2209797974981 : ℚ) / 1152921504606846976, (2209797975007 : ℚ) / 1152921504606846976⟩]]

def state118 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state118, box118⟩

end ABCFlow.Leg2Tangent.Q0
