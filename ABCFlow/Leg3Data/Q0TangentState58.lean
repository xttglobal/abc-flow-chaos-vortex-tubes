/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State58
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box58 : Fin 2 → JetChecker.Box := ![![⟨(-42704789 : ℚ) / 18014398509481984, (2733106029 : ℚ) / 1152921504606846976⟩, ⟨(-1241080749 : ℚ) / 1152921504606846976, (155135093 : ℚ) / 144115188075855872⟩, ⟨(-1073398363 : ℚ) / 1152921504606846976, (536699183 : ℚ) / 576460752303423488⟩], ![⟨(-64078603771 : ℚ) / 576460752303423488, (128157209143 : ℚ) / 1152921504606846976⟩, ⟨(-14378963089 : ℚ) / 1152921504606846976, (14378963099 : ℚ) / 1152921504606846976⟩, ⟨(-1502879393 : ℚ) / 144115188075855872, (6011517573 : ℚ) / 576460752303423488⟩]]

def state58 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state58, box58⟩

end ABCFlow.Leg3Tangent.Q0
