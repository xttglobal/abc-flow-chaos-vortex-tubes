/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State62
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box62 : Fin 2 → JetChecker.Box := ![![⟨(-6627376267 : ℚ) / 1152921504606846976, (3313686443 : ℚ) / 576460752303423488⟩, ⟨(-1745341089 : ℚ) / 576460752303423488, (3490682171 : ℚ) / 1152921504606846976⟩, ⟨(-507905749 : ℚ) / 144115188075855872, (507905749 : ℚ) / 144115188075855872⟩], ![⟨(-105959693405 : ℚ) / 576460752303423488, (105959694515 : ℚ) / 576460752303423488⟩, ⟨(-8512915705 : ℚ) / 288230376151711744, (34051662821 : ℚ) / 1152921504606846976⟩, ⟨(-9749356187 : ℚ) / 288230376151711744, (38997424747 : ℚ) / 1152921504606846976⟩]]

def state62 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state62, box62⟩

end ABCFlow.Leg4Tangent.Q3
