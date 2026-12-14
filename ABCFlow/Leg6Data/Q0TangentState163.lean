/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State163
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box163 : Fin 2 → JetChecker.Box := ![![⟨(-3264208939613 : ℚ) / 1152921504606846976, (3264208947283 : ℚ) / 1152921504606846976⟩, ⟨(-711728185989 : ℚ) / 1152921504606846976, (711728186069 : ℚ) / 1152921504606846976⟩, ⟨(-314539436987 : ℚ) / 1152921504606846976, (314539436991 : ℚ) / 1152921504606846976⟩], ![⟨(-16262142589469 : ℚ) / 576460752303423488, (32524285177589 : ℚ) / 1152921504606846976⟩, ⟨(-1955258119219 : ℚ) / 576460752303423488, (3910516238433 : ℚ) / 1152921504606846976⟩, ⟨(-1581981252629 : ℚ) / 1152921504606846976, (1581981252627 : ℚ) / 1152921504606846976⟩]]

def state163 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state163, box163⟩

end ABCFlow.Leg6Tangent.Q0
