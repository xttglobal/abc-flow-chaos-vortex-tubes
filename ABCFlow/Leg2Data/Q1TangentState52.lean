/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State52
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box52 : Fin 2 → JetChecker.Box := ![![⟨(-163599899 : ℚ) / 288230376151711744, (81799893 : ℚ) / 144115188075855872⟩, ⟨(-85926469 : ℚ) / 576460752303423488, (42963233 : ℚ) / 288230376151711744⟩, ⟨(-149544117 : ℚ) / 1152921504606846976, (149544119 : ℚ) / 1152921504606846976⟩], ![⟨(-12519768049 : ℚ) / 288230376151711744, (12519767969 : ℚ) / 288230376151711744⟩, ⟨(-2998188911 : ℚ) / 1152921504606846976, (2998188907 : ℚ) / 1152921504606846976⟩, ⟨(-1043464965 : ℚ) / 576460752303423488, (2086929931 : ℚ) / 1152921504606846976⟩]]

def state52 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state52, box52⟩

end ABCFlow.Leg2Tangent.Q1
