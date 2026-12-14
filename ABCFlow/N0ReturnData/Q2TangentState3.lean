/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State3
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box3 : Fin 2 → JetChecker.Box := ![![⟨(-22463 : ℚ) / 1152921504606846976, (22463 : ℚ) / 1152921504606846976⟩, ⟨(-20327 : ℚ) / 1152921504606846976, (20327 : ℚ) / 1152921504606846976⟩, ⟨(-9181 : ℚ) / 576460752303423488, (9181 : ℚ) / 576460752303423488⟩], ![⟨(-5003433 : ℚ) / 1152921504606846976, (5003437 : ℚ) / 1152921504606846976⟩, ⟨(-567841 : ℚ) / 144115188075855872, (567841 : ℚ) / 144115188075855872⟩, ⟨(-4104807 : ℚ) / 1152921504606846976, (2052403 : ℚ) / 576460752303423488⟩]]

def state3 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state3, box3⟩

end ABCFlow.N0ReturnTangent.Q2
