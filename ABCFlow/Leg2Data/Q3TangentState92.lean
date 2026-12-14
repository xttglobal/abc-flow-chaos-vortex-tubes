/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State92
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box92 : Fin 2 → JetChecker.Box := ![![⟨(-58969008169 : ℚ) / 144115188075855872, (117938016343 : ℚ) / 288230376151711744⟩, ⟨(-4411862497 : ℚ) / 72057594037927936, (70589799951 : ℚ) / 1152921504606846976⟩, ⟨(-5282016761 : ℚ) / 144115188075855872, (42256134091 : ℚ) / 1152921504606846976⟩], ![⟨(-4134112899421 : ℚ) / 1152921504606846976, (4134112897287 : ℚ) / 1152921504606846976⟩, ⟨(-147272427327 : ℚ) / 288230376151711744, (294544854659 : ℚ) / 576460752303423488⟩, ⟨(-350540296859 : ℚ) / 1152921504606846976, (87635074213 : ℚ) / 288230376151711744⟩]]

def state92 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state92, box92⟩

end ABCFlow.Leg2Tangent.Q3
