/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State24
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box24 : Fin 2 → JetChecker.Box := ![![⟨(-1412415 : ℚ) / 1152921504606846976, (1412417 : ℚ) / 1152921504606846976⟩, ⟨(-567499 : ℚ) / 576460752303423488, (8867 : ℚ) / 9007199254740992⟩, ⟨(-222479 : ℚ) / 1152921504606846976, (222481 : ℚ) / 1152921504606846976⟩], ![⟨(-155489579 : ℚ) / 576460752303423488, (310979153 : ℚ) / 1152921504606846976⟩, ⟨(-249778941 : ℚ) / 1152921504606846976, (62444737 : ℚ) / 288230376151711744⟩, ⟨(-45669537 : ℚ) / 1152921504606846976, (1427173 : ℚ) / 36028797018963968⟩]]

def state24 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state24, box24⟩

end ABCFlow.Leg7Tangent.Q0
