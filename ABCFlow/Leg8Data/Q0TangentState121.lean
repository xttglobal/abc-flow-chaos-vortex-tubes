/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State121
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box121 : Fin 2 → JetChecker.Box := ![![⟨(-3074548755105 : ℚ) / 1152921504606846976, (3074548754773 : ℚ) / 1152921504606846976⟩, ⟨(-288824193903 : ℚ) / 288230376151711744, (577648387797 : ℚ) / 576460752303423488⟩, ⟨(-199382309859 : ℚ) / 576460752303423488, (398764619705 : ℚ) / 1152921504606846976⟩], ![⟨(-18608118973619 : ℚ) / 1152921504606846976, (18608118975597 : ℚ) / 1152921504606846976⟩, ⟨(-3427391865783 : ℚ) / 576460752303423488, (3427391865791 : ℚ) / 576460752303423488⟩, ⟨(-582162649575 : ℚ) / 288230376151711744, (1164325299153 : ℚ) / 576460752303423488⟩]]

def state121 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state121, box121⟩

end ABCFlow.Leg8Tangent.Q0
