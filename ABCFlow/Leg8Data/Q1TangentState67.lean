/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State67
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box67 : Fin 2 → JetChecker.Box := ![![⟨(-3741008099 : ℚ) / 288230376151711744, (14964032535 : ℚ) / 1152921504606846976⟩, ⟨(-8516845973 : ℚ) / 576460752303423488, (17033691947 : ℚ) / 1152921504606846976⟩, ⟨(-1923866383 : ℚ) / 144115188075855872, (1923866383 : ℚ) / 144115188075855872⟩], ![⟨(-205655805353 : ℚ) / 1152921504606846976, (51413951575 : ℚ) / 288230376151711744⟩, ⟨(-126105935953 : ℚ) / 1152921504606846976, (31526483989 : ℚ) / 288230376151711744⟩, ⟨(-56651371759 : ℚ) / 576460752303423488, (113302743521 : ℚ) / 1152921504606846976⟩]]

def state67 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state67, box67⟩

end ABCFlow.Leg8Tangent.Q1
