/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State72
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box72 : Fin 2 → JetChecker.Box := ![![⟨(-1079779585 : ℚ) / 72057594037927936, (2159559359 : ℚ) / 144115188075855872⟩, ⟨(-28291115723 : ℚ) / 1152921504606846976, (28291115739 : ℚ) / 1152921504606846976⟩, ⟨(-22824042001 : ℚ) / 1152921504606846976, (22824042003 : ℚ) / 1152921504606846976⟩], ![⟨(-212237018487 : ℚ) / 1152921504606846976, (106118508279 : ℚ) / 576460752303423488⟩, ⟨(-233312262025 : ℚ) / 1152921504606846976, (233312262015 : ℚ) / 1152921504606846976⟩, ⟨(-23373735513 : ℚ) / 144115188075855872, (23373735513 : ℚ) / 144115188075855872⟩]]

def state72 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state72, box72⟩

end ABCFlow.Leg4Tangent.Q1
