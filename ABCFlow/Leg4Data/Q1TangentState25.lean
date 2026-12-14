/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State25
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box25 : Fin 2 → JetChecker.Box := ![![⟨(-172413 : ℚ) / 144115188075855872, (1379309 : ℚ) / 1152921504606846976⟩, ⟨(-34065 : ℚ) / 36028797018963968, (1090099 : ℚ) / 1152921504606846976⟩, ⟨(-211007 : ℚ) / 1152921504606846976, (211007 : ℚ) / 1152921504606846976⟩], ![⟨(-187857521 : ℚ) / 576460752303423488, (187857515 : ℚ) / 576460752303423488⟩, ⟨(-73925941 : ℚ) / 288230376151711744, (147851871 : ℚ) / 576460752303423488⟩, ⟨(-51008753 : ℚ) / 1152921504606846976, (3188047 : ℚ) / 72057594037927936⟩]]

def state25 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state25, box25⟩

end ABCFlow.Leg4Tangent.Q1
