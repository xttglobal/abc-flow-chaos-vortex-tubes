/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State88
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box88 : Fin 2 → JetChecker.Box := ![![⟨(-134763425533 : ℚ) / 576460752303423488, (134763424823 : ℚ) / 576460752303423488⟩, ⟨(-78550853543 : ℚ) / 1152921504606846976, (9818856691 : ℚ) / 144115188075855872⟩, ⟨(-57681388365 : ℚ) / 1152921504606846976, (57681388375 : ℚ) / 1152921504606846976⟩], ![⟨(-1154220137289 : ℚ) / 576460752303423488, (2308440273865 : ℚ) / 1152921504606846976⟩, ⟨(-639801015095 : ℚ) / 1152921504606846976, (639801015131 : ℚ) / 1152921504606846976⟩, ⟨(-234711791935 : ℚ) / 576460752303423488, (117355895959 : ℚ) / 288230376151711744⟩]]

def state88 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state88, box88⟩

end ABCFlow.Leg4Tangent.Q0
