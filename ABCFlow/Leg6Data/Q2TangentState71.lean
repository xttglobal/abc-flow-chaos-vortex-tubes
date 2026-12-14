/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State71
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box71 : Fin 2 → JetChecker.Box := ![![⟨(-79869297 : ℚ) / 36028797018963968, (2555817419 : ℚ) / 1152921504606846976⟩, ⟨(-586076337 : ℚ) / 1152921504606846976, (36629771 : ℚ) / 72057594037927936⟩, ⟨(-311806693 : ℚ) / 576460752303423488, (155903343 : ℚ) / 288230376151711744⟩], ![⟨(-34851577803 : ℚ) / 576460752303423488, (8712894449 : ℚ) / 144115188075855872⟩, ⟨(-9500387059 : ℚ) / 1152921504606846976, (593774191 : ℚ) / 72057594037927936⟩, ⟨(-5071425313 : ℚ) / 576460752303423488, (10142850619 : ℚ) / 1152921504606846976⟩]]

def state71 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state71, box71⟩

end ABCFlow.Leg6Tangent.Q2
