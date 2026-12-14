/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State99
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box99 : Fin 2 → JetChecker.Box := ![![⟨(-65982073299 : ℚ) / 72057594037927936, (1055713178853 : ℚ) / 1152921504606846976⟩, ⟨(-139654408757 : ℚ) / 1152921504606846976, (69827204379 : ℚ) / 576460752303423488⟩, ⟨(-48343308417 : ℚ) / 576460752303423488, (24171654209 : ℚ) / 288230376151711744⟩], ![⟨(-8288030802111 : ℚ) / 1152921504606846976, (8288030808555 : ℚ) / 1152921504606846976⟩, ⟨(-997157308003 : ℚ) / 1152921504606846976, (997157307987 : ℚ) / 1152921504606846976⟩, ⟨(-667712575443 : ℚ) / 1152921504606846976, (667712575457 : ℚ) / 1152921504606846976⟩]]

def state99 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state99, box99⟩

end ABCFlow.Leg7Tangent.Q2
