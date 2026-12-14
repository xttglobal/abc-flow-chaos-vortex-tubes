/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State53
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box53 : Fin 2 → JetChecker.Box := ![![⟨(-914736167 : ℚ) / 1152921504606846976, (914735181 : ℚ) / 1152921504606846976⟩, ⟨(-265670113 : ℚ) / 1152921504606846976, (132835051 : ℚ) / 576460752303423488⟩, ⟨(-228500951 : ℚ) / 1152921504606846976, (228500951 : ℚ) / 1152921504606846976⟩], ![⟨(-14887881451 : ℚ) / 288230376151711744, (59551526163 : ℚ) / 1152921504606846976⟩, ⟨(-3821594007 : ℚ) / 1152921504606846976, (3821594009 : ℚ) / 1152921504606846976⟩, ⟨(-1384859755 : ℚ) / 576460752303423488, (2769719511 : ℚ) / 1152921504606846976⟩]]

def state53 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state53, box53⟩

end ABCFlow.N0ReturnTangent.Q2
