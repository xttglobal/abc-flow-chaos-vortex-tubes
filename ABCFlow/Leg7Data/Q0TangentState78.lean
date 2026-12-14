/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State78
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box78 : Fin 2 → JetChecker.Box := ![![⟨(-81120611919 : ℚ) / 1152921504606846976, (81120610945 : ℚ) / 1152921504606846976⟩, ⟨(-26479819539 : ℚ) / 576460752303423488, (52959639061 : ℚ) / 1152921504606846976⟩, ⟨(-67426125481 : ℚ) / 1152921504606846976, (16856531369 : ℚ) / 288230376151711744⟩], ![⟨(-167252232973 : ℚ) / 288230376151711744, (167252232985 : ℚ) / 288230376151711744⟩, ⟨(-25336313307 : ℚ) / 72057594037927936, (202690506459 : ℚ) / 576460752303423488⟩, ⟨(-513819894739 : ℚ) / 1152921504606846976, (256909947375 : ℚ) / 576460752303423488⟩]]

def state78 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state78, box78⟩

end ABCFlow.Leg7Tangent.Q0
