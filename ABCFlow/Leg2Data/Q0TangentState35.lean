/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State35
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box35 : Fin 2 → JetChecker.Box := ![![⟨(-14353637 : ℚ) / 1152921504606846976, (7176813 : ℚ) / 576460752303423488⟩, ⟨(-6146889 : ℚ) / 1152921504606846976, (6146871 : ℚ) / 1152921504606846976⟩, ⟨(-2248435 : ℚ) / 1152921504606846976, (2248435 : ℚ) / 1152921504606846976⟩], ![⟨(-2589728141 : ℚ) / 1152921504606846976, (2589728155 : ℚ) / 1152921504606846976⟩, ⟨(-463845057 : ℚ) / 576460752303423488, (231922529 : ℚ) / 288230376151711744⟩, ⟨(-27475365 : ℚ) / 144115188075855872, (219802921 : ℚ) / 1152921504606846976⟩]]

def state35 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state35, box35⟩

end ABCFlow.Leg2Tangent.Q0
