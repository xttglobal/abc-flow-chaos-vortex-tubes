/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State30
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box30 : Fin 2 → JetChecker.Box := ![![⟨(-4344103 : ℚ) / 1152921504606846976, (4344103 : ℚ) / 1152921504606846976⟩, ⟨(-92361 : ℚ) / 36028797018963968, (184721 : ℚ) / 72057594037927936⟩, ⟨(-366357 : ℚ) / 576460752303423488, (732713 : ℚ) / 1152921504606846976⟩], ![⟨(-117075971 : ℚ) / 144115188075855872, (936607775 : ℚ) / 1152921504606846976⟩, ⟨(-603991899 : ℚ) / 1152921504606846976, (603991901 : ℚ) / 1152921504606846976⟩, ⟨(-7065283 : ℚ) / 72057594037927936, (113044529 : ℚ) / 1152921504606846976⟩]]

def state30 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state30, box30⟩

end ABCFlow.Leg2Tangent.Q0
