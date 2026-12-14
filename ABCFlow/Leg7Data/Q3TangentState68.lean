/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State68
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box68 : Fin 2 → JetChecker.Box := ![![⟨(-4715601501 : ℚ) / 288230376151711744, (18862405517 : ℚ) / 1152921504606846976⟩, ⟨(-21440558205 : ℚ) / 1152921504606846976, (10720279103 : ℚ) / 576460752303423488⟩, ⟨(-19270439571 : ℚ) / 1152921504606846976, (19270439569 : ℚ) / 1152921504606846976⟩], ![⟨(-133519334695 : ℚ) / 576460752303423488, (133519335555 : ℚ) / 576460752303423488⟩, ⟨(-42021606567 : ℚ) / 288230376151711744, (84043213137 : ℚ) / 576460752303423488⟩, ⟨(-75127360665 : ℚ) / 576460752303423488, (75127360667 : ℚ) / 576460752303423488⟩]]

def state68 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state68, box68⟩

end ABCFlow.Leg7Tangent.Q3
