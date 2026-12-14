/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State14
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box14 : Fin 2 → JetChecker.Box := ![![⟨(-76617 : ℚ) / 288230376151711744, (306461 : ℚ) / 1152921504606846976⟩, ⟨(-106799 : ℚ) / 576460752303423488, (213603 : ℚ) / 1152921504606846976⟩, ⟨(-13509 : ℚ) / 144115188075855872, (108071 : ℚ) / 1152921504606846976⟩], ![⟨(-35989081 : ℚ) / 576460752303423488, (71978163 : ℚ) / 1152921504606846976⟩, ⟨(-50301649 : ℚ) / 1152921504606846976, (50301645 : ℚ) / 1152921504606846976⟩, ⟨(-25504009 : ℚ) / 1152921504606846976, (25504007 : ℚ) / 1152921504606846976⟩]]

def state14 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state14, box14⟩

end ABCFlow.N0ReturnTangent.Q3
