/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State107
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box107 : Fin 2 → JetChecker.Box := ![![⟨(-330820273319 : ℚ) / 1152921504606846976, (330820274855 : ℚ) / 1152921504606846976⟩, ⟨(-238018800631 : ℚ) / 1152921504606846976, (119009400307 : ℚ) / 576460752303423488⟩, ⟨(-78920090913 : ℚ) / 576460752303423488, (157840181835 : ℚ) / 1152921504606846976⟩], ![⟨(-2756713475443 : ℚ) / 1152921504606846976, (86147296105 : ℚ) / 36028797018963968⟩, ⟨(-860849296827 : ℚ) / 576460752303423488, (1721698593663 : ℚ) / 1152921504606846976⟩, ⟨(-539298298323 : ℚ) / 576460752303423488, (134824574581 : ℚ) / 144115188075855872⟩]]

def state107 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state107, box107⟩

end ABCFlow.Leg2Tangent.Q2
