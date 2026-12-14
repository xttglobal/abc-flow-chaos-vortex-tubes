/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State7
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box7 : Fin 2 → JetChecker.Box := ![![⟨(-53601 : ℚ) / 1152921504606846976, (53599 : ℚ) / 1152921504606846976⟩, ⟨(-25143 : ℚ) / 576460752303423488, (25143 : ℚ) / 576460752303423488⟩, ⟨(-44159 : ℚ) / 1152921504606846976, (345 : ℚ) / 9007199254740992⟩], ![⟨(-6637267 : ℚ) / 576460752303423488, (13274535 : ℚ) / 1152921504606846976⟩, ⟨(-1565641 : ℚ) / 144115188075855872, (6262563 : ℚ) / 576460752303423488⟩, ⟨(-11016739 : ℚ) / 1152921504606846976, (2754185 : ℚ) / 288230376151711744⟩]]

def state7 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state7, box7⟩

end ABCFlow.Leg2Tangent.Q2
