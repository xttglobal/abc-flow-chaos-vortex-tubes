/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State106
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box106 : Fin 2 → JetChecker.Box := ![![⟨(-512905268635 : ℚ) / 1152921504606846976, (256452633223 : ℚ) / 576460752303423488⟩, ⟨(-246776833839 : ℚ) / 1152921504606846976, (123388416911 : ℚ) / 576460752303423488⟩, ⟨(-56253797265 : ℚ) / 576460752303423488, (56253797269 : ℚ) / 576460752303423488⟩], ![⟨(-4230482218543 : ℚ) / 1152921504606846976, (4230482217421 : ℚ) / 1152921504606846976⟩, ⟨(-1736162357881 : ℚ) / 1152921504606846976, (868081178965 : ℚ) / 576460752303423488⟩, ⟨(-186469142585 : ℚ) / 288230376151711744, (745876570321 : ℚ) / 1152921504606846976⟩]]

def state106 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state106, box106⟩

end ABCFlow.Leg4Tangent.Q0
