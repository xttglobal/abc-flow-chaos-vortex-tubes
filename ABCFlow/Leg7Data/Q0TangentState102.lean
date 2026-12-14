/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State102
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box102 : Fin 2 → JetChecker.Box := ![![⟨(-113513397601 : ℚ) / 144115188075855872, (908107176011 : ℚ) / 1152921504606846976⟩, ⟨(-107543279075 : ℚ) / 576460752303423488, (215086558149 : ℚ) / 1152921504606846976⟩, ⟨(-104587878185 : ℚ) / 1152921504606846976, (104587878181 : ℚ) / 1152921504606846976⟩], ![⟨(-7040776790467 : ℚ) / 1152921504606846976, (3520388395381 : ℚ) / 576460752303423488⟩, ⟨(-1463968625885 : ℚ) / 1152921504606846976, (365992156467 : ℚ) / 288230376151711744⟩, ⟨(-673228081049 : ℚ) / 1152921504606846976, (673228081057 : ℚ) / 1152921504606846976⟩]]

def state102 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state102, box102⟩

end ABCFlow.Leg7Tangent.Q0
