/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State69
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box69 : Fin 2 → JetChecker.Box := ![![⟨(-14670425041 : ℚ) / 1152921504606846976, (14670425637 : ℚ) / 1152921504606846976⟩, ⟨(-21449888775 : ℚ) / 1152921504606846976, (21449888785 : ℚ) / 1152921504606846976⟩, ⟨(-571437191 : ℚ) / 36028797018963968, (18285990109 : ℚ) / 1152921504606846976⟩], ![⟨(-187387345241 : ℚ) / 1152921504606846976, (187387346027 : ℚ) / 1152921504606846976⟩, ⟨(-168495736661 : ℚ) / 1152921504606846976, (84247868333 : ℚ) / 576460752303423488⟩, ⟨(-17839774179 : ℚ) / 144115188075855872, (71359096717 : ℚ) / 576460752303423488⟩]]

def state69 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state69, box69⟩

end ABCFlow.N0ReturnTangent.Q1
