/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State91
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box91 : Fin 2 → JetChecker.Box := ![![⟨(-66925535645 : ℚ) / 144115188075855872, (267702142145 : ℚ) / 576460752303423488⟩, ⟨(-44741816025 : ℚ) / 576460752303423488, (89483632055 : ℚ) / 1152921504606846976⟩, ⟨(-52155588405 : ℚ) / 1152921504606846976, (26077794201 : ℚ) / 576460752303423488⟩], ![⟨(-2010687058005 : ℚ) / 576460752303423488, (4021374120741 : ℚ) / 1152921504606846976⟩, ⟨(-160745656735 : ℚ) / 288230376151711744, (642982626941 : ℚ) / 1152921504606846976⟩, ⟨(-373240388161 : ℚ) / 1152921504606846976, (373240388163 : ℚ) / 1152921504606846976⟩]]

def state91 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state91, box91⟩

end ABCFlow.Leg8Tangent.Q0
