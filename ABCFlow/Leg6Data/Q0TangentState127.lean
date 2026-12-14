/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State127
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box127 : Fin 2 → JetChecker.Box := ![![⟨(-83605871133 : ℚ) / 144115188075855872, (668846973961 : ℚ) / 1152921504606846976⟩, ⟨(-62825302181 : ℚ) / 1152921504606846976, (31412651167 : ℚ) / 576460752303423488⟩, ⟨(-40833072643 : ℚ) / 1152921504606846976, (40833072645 : ℚ) / 1152921504606846976⟩], ![⟨(-2608278250421 : ℚ) / 288230376151711744, (10433113000935 : ℚ) / 1152921504606846976⟩, ⟨(-543187719121 : ℚ) / 1152921504606846976, (33949232445 : ℚ) / 72057594037927936⟩, ⟨(-259516531961 : ℚ) / 1152921504606846976, (32439566495 : ℚ) / 144115188075855872⟩]]

def state127 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state127, box127⟩

end ABCFlow.Leg6Tangent.Q0
