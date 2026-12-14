/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State104
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box104 : Fin 2 → JetChecker.Box := ![![⟨(-398080558765 : ℚ) / 1152921504606846976, (398080560451 : ℚ) / 1152921504606846976⟩, ⟨(-22926921177 : ℚ) / 144115188075855872, (183415369415 : ℚ) / 1152921504606846976⟩, ⟨(-81141071973 : ℚ) / 1152921504606846976, (81141071977 : ℚ) / 1152921504606846976⟩], ![⟨(-3608336295283 : ℚ) / 1152921504606846976, (1804168148513 : ℚ) / 576460752303423488⟩, ⟨(-714520172141 : ℚ) / 576460752303423488, (714520172139 : ℚ) / 576460752303423488⟩, ⟨(-149043103889 : ℚ) / 288230376151711744, (596172415557 : ℚ) / 1152921504606846976⟩]]

def state104 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state104, box104⟩

end ABCFlow.Leg3Tangent.Q1
