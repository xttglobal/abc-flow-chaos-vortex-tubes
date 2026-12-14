/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State176
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box176 : Fin 2 → JetChecker.Box := ![![⟨(-1355393307885 : ℚ) / 576460752303423488, (2710786618503 : ℚ) / 1152921504606846976⟩, ⟨(-2316217408651 : ℚ) / 1152921504606846976, (579054352187 : ℚ) / 288230376151711744⟩, ⟨(-1268208897457 : ℚ) / 576460752303423488, (2536417794851 : ℚ) / 1152921504606846976⟩], ![⟨(-2259291309001 : ℚ) / 144115188075855872, (18074330473649 : ℚ) / 1152921504606846976⟩, ⟨(-5890749134295 : ℚ) / 576460752303423488, (368171820895 : ℚ) / 36028797018963968⟩, ⟨(-6243418551817 : ℚ) / 576460752303423488, (1560854637953 : ℚ) / 144115188075855872⟩]]

def state176 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state176, box176⟩

end ABCFlow.Leg6Tangent.Q2
