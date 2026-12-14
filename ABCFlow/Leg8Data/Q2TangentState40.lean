/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State40
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box40 : Fin 2 → JetChecker.Box := ![![⟨(-6450393 : ℚ) / 144115188075855872, (51603059 : ℚ) / 1152921504606846976⟩, ⟨(-14275627 : ℚ) / 1152921504606846976, (14275613 : ℚ) / 1152921504606846976⟩, ⟨(-3888301 : ℚ) / 576460752303423488, (972075 : ℚ) / 144115188075855872⟩], ![⟨(-3281375679 : ℚ) / 576460752303423488, (1640687833 : ℚ) / 288230376151711744⟩, ⟨(-1192192471 : ℚ) / 1152921504606846976, (298048113 : ℚ) / 288230376151711744⟩, ⟨(-48169219 : ℚ) / 144115188075855872, (385353753 : ℚ) / 1152921504606846976⟩]]

def state40 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state40, box40⟩

end ABCFlow.Leg8Tangent.Q2
