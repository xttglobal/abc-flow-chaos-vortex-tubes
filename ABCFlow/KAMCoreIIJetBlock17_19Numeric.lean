/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIJetBlock17_19Endpoints
import ABCFlow.KAMCoreIIJetBlock17_19Recurrences
set_option autoImplicit false
set_option maxHeartbeats 2000000
set_option maxRecDepth 65536
namespace ABCFlow.KAMCoreIIJetStep17
open ScaledJetChecker KAMCoreIIPrecise

theorem certificate_valid : certificate.Valid := by
  refine ⟨tangent17_0_valid,tangent17_1_valid,h00_valid,h01_valid,h11_valid,
    k000_valid,k001_valid,k011_valid,k111_valid,?_⟩
  intro j
  exact ⟨h00_included j,h01_included j,h11_included j,k000_included j,
    k001_included j,k011_included j,k111_included j⟩
end ABCFlow.KAMCoreIIJetStep17

namespace ABCFlow.KAMCoreIIJetStep18
open ScaledJetChecker KAMCoreIIPrecise

theorem certificate_valid : certificate.Valid := by
  refine ⟨tangent18_0_valid,tangent18_1_valid,h00_valid,h01_valid,h11_valid,
    k000_valid,k001_valid,k011_valid,k111_valid,?_⟩
  intro j
  exact ⟨h00_included j,h01_included j,h11_included j,k000_included j,
    k001_included j,k011_included j,k111_included j⟩
end ABCFlow.KAMCoreIIJetStep18

namespace ABCFlow.KAMCoreIIJetStep19
open ScaledJetChecker KAMCoreIIPrecise

theorem certificate_valid : certificate.Valid := by
  refine ⟨tangent19_0_valid,tangent19_1_valid,h00_valid,h01_valid,h11_valid,
    k000_valid,k001_valid,k011_valid,k111_valid,?_⟩
  intro j
  exact ⟨h00_included j,h01_included j,h11_included j,k000_included j,
    k001_included j,k011_included j,k111_included j⟩
end ABCFlow.KAMCoreIIJetStep19
