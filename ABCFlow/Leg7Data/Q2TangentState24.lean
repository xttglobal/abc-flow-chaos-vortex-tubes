/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State24
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box24 : Fin 2 → JetChecker.Box := ![![⟨(-44133 : ℚ) / 36028797018963968, (1412265 : ℚ) / 1152921504606846976⟩, ⟨(-567441 : ℚ) / 576460752303423488, (567449 : ℚ) / 576460752303423488⟩, ⟨(-222561 : ℚ) / 1152921504606846976, (222561 : ℚ) / 1152921504606846976⟩], ![⟨(-155482973 : ℚ) / 576460752303423488, (155482977 : ℚ) / 576460752303423488⟩, ⟨(-249777123 : ℚ) / 1152921504606846976, (15611071 : ℚ) / 72057594037927936⟩, ⟨(-1428307 : ℚ) / 36028797018963968, (1428307 : ℚ) / 36028797018963968⟩]]

def state24 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state24, box24⟩

end ABCFlow.Leg7Tangent.Q2
