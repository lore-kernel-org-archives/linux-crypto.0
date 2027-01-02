Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798874487;
	b=J8wxR9bGBUDKX1QjU9JM1R58miiiWYbhGz+7HI3cUwrJbM0GvOgnGygU+lgHFvDdmLMe
	 NO51Gtf6fRORLKkh2IM662yZwTewJCsVDRbO0HdsRZcYg1ldSuFLX3aMcexeidwlEotMO
	 alJwnWYpWsp4bBSrFT+P+JYEnRbWH/mZ+kLWXXwnmFwf+9BloWUe21R9fB9NuHFydNtIK
	 87UBMJm6mxl3mid2zx/N1lGFQCS2Tzfk5EJ064hG79aym8SmJA40ZnnOWVrI4poIWZ4sV
	 ZIZ3J7NN0Y71f2dFeiV4yOI1g+IQRJ2m0ZAD+mxkUXQKStU5ziUSLcivaIMPPnMEDWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798874487;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Wx8bxMDAY6TpxgMVPgsMOJd5jS5uK5gBt+2UWnAEM6k=;
	b=Ip2zVXbcV3BiFoDfwVM5aWrUtRH8Zt9BjFYu4veQQETImo0DHTYsDhsL92FvoERBthPn
	 PsZ7yj+I6I9iFkJOy+aciqUW2U8fTy0vVY36/wr8wzK9W9fm6eroyE9el6z334qS7kTIg
	 Jh9XEJ26IXhJb1NmVBfVJgCZiFOl72xqx7wrG8DBN68DmL8qD2VbxDRtIg9Cc4Orx1ye3
	 eAiIKZXLqy3BOffzh6GsZcLESGU8CeEk0xFRQ/zFzX8YD1ad+LJEu2ZYBMwSv4hY+DQbi
	 UcXvH4XdbSAkF4H8SRnhVIZmlkk13rUTtninbU/50Ugl8+zWNSfAIHN2/hgdZGNcTHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=faMJHt+b;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FA64606A31F;
	Sat,  2 Jan 2027 07:21:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FA64606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=faMJHt+b
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 75DD340E04A9;
	Sat,  2 Jan 2027 07:21:17 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id W5GqYDAsbl61; Sat,  2 Jan 2027 07:21:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1798874471; bh=Wx8bxMDAY6TpxgMVPgsMOJd5jS5uK5gBt+2UWnAEM6k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=faMJHt+b5TJ2jGQffFoAyrwHXcbAc4j8E8pUTSVtVzqcSaTGScN2zwkoB+N/1VAo2
	 le5P6/sO/ntSVtQzWO9Co7G4oojDX+fLpHB11/5NoWKUH1ovdAs34wEqA0TOEUxUAn
	 aSPOE3Hf7p8+YKUo3NBwiwEE395c++eY507fu6S1/4KlwFPs7wuJChgnwnx1dyFFZj
	 b/RRjxaU0hL9sCgKIeyNU/vTtcr43R5Z0u3k8oY23o9OZVcCDQSLTszJBTrwQJtvxy
	 9jFUQcuuMyGl5fPlQfiAVqqKeE/hkSNQdX6rcFKkcQS58rocz2HcJk1cUn9zi+FDNY
	 RIdJGSO/zJGYpTqbPtefWgaa5KIO7fl24WuJXmNrHM7hTIP+rtBVA09Y+ZBe8THoOm
	 Md/iKZPoLdwq4aUrGDW75sT0ANfLPMJ+w2yu2zGOrGR1wpoHqzB9ok0hwBoofiNbCw
	 wKHjxN4+AMAiSLTtcqg59Ta742/q7sy9CEawshxPXBpmD8sPNbkpf+4l7LWELu0ly1
	 0rDXsTrFu9VoiE2+vjsw4vZwdxi/hfE3ogAmEVJ63KVPVOnqZmtBZAT6gKgtbxTSii
	 IoAFD2ef4sGmcGSizhUjqtbsYFRQp5E2rmdAmwdPhOuxR2RWbssoK1OQywlwDNjhWk
	 lpIIKfudVloIHdaVMebsGNOg=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 35CC040E01B5;
	Sat,  2 Jan 2027 07:20:59 +0000 (UTC)
Date: Fri, 1 Jan 2027 23:20:55 -0800
From: Borislav Petkov <bp@alien8.de>
To: x86-ML <x86@kernel.org>
Cc: Sohil Mehta <sohil.mehta@intel.com>,
	Sean Christopherson <seanjc@google.com>,
	LKML <linux-kernel@vger.kernel.org>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"Luck, Tony" <tony.luck@intel.com>, linux-acpi@vger.kernel.org,
	kvm@vger.kernel.org, linux-pm@vger.kernel.org,
	linux-crypto@vger.kernel.org, iommu@lists.linux.dev,
	platform-driver-x86@vger.kernel.org
Subject: [PATCH] x86/cpu: Make AMD uarch detection better
Message-ID: <20270102072055.GBazilVyz3GY5i8bBj@fat_crate.local>
References: <20261022040047.GDatmKb9L_fwqBGQ0_@fat_crate.local>
 <auDBUQQ9Ympsobkh@google.com>
 <20261028044653.GBauF-PdTS6gsOOozC@fat_crate.local>
 <auIBRhu4Zs3UgsQ7@google.com>
 <20261028153458.GBauIWIhGKCYhaxl2_@fat_crate.local>
 <20261029175611.GEauOIu-Xi9_DGVXKe@fat_crate.local>
 <2a6f9c90-a6a3-4b4b-a77b-9a3b99d66d4a@intel.com>
 <20261031015500.GGauVKdGNWuqeo0MG_@fat_crate.local>
 <c9984c6e-9829-4e47-a1d1-50886ad9a83d@intel.com>
 <20261031053259.GKauV9i_VyDoLdMlwl@fat_crate.local>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261031053259.GKauV9i_VyDoLdMlwl@fat_crate.local>

Add a uarch generation-based enum of AMD uarches with which range checks
of CPU microarchitectures can be done. This is much better than the
X86_FEATURE_ZEN* artificial feature flags which wouldn't allow such
range checks and are generally clumsy to handle.

Keep it simple and refrain from adding all kinds of helpers and so on
glue as it is not really necessary. The X86_FEATURE_ZEN* defines get
converted to reserved flag bits because they're part of the x86 cpuid
db:

  https://gitlab.com/x86-cpuid.org/x86-cpuid-db

Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Link: https://lore.kernel.org/r/20261022040047.GDatmKb9L_fwqBGQ0_@fat_crate.local
---
 arch/x86/events/amd/core.c               |  6 ++--
 arch/x86/events/amd/ibs.c                |  3 +-
 arch/x86/include/asm/cpu_device_id.h     |  8 ++---
 arch/x86/include/asm/cpufeatures.h       | 12 +++----
 arch/x86/include/asm/processor.h         | 16 ++++++++-
 arch/x86/kernel/acpi/cppc.c              |  6 ++--
 arch/x86/kernel/cpu/amd.c                | 43 +++++++++++-----------
 arch/x86/kvm/svm/avic.c                  | 10 ++----
 drivers/cpufreq/amd-pstate.c             | 46 ++++++++++++++----------
 drivers/crypto/ccp/sev-dev.c             |  9 +++--
 drivers/iommu/amd/init.c                 |  9 ++---
 drivers/platform/x86/amd/pmc/mp1_stb.c   |  5 +--
 tools/arch/x86/include/asm/cpufeatures.h | 12 +++----
 13 files changed, 100 insertions(+), 85 deletions(-)

diff --git a/arch/x86/events/amd/core.c b/arch/x86/events/amd/core.c
index fc00cd6d8ea6..0f59f550edd4 100644
--- a/arch/x86/events/amd/core.c
+++ b/arch/x86/events/amd/core.c
@@ -291,13 +291,13 @@ static const u64 amd_zen4_perfmon_event_map[PERF_COUNT_HW_MAX] =
 
 static u64 amd_pmu_event_map(int hw_event)
 {
-	if (cpu_feature_enabled(X86_FEATURE_ZEN4) || boot_cpu_data.x86 >= 0x1a)
+	if (boot_cpu_data.x86_uarch >= AMD_UARCH_ZEN4)
 		return amd_zen4_perfmon_event_map[hw_event];
 
-	if (cpu_feature_enabled(X86_FEATURE_ZEN2) || boot_cpu_data.x86 >= 0x19)
+	if (boot_cpu_data.x86_uarch >= AMD_UARCH_ZEN2)
 		return amd_zen2_perfmon_event_map[hw_event];
 
-	if (cpu_feature_enabled(X86_FEATURE_ZEN1))
+	if (boot_cpu_data.x86_uarch >= AMD_UARCH_ZEN1)
 		return amd_zen1_perfmon_event_map[hw_event];
 
 	return amd_perfmon_event_map[hw_event];
diff --git a/arch/x86/events/amd/ibs.c b/arch/x86/events/amd/ibs.c
index 611880837e61..5ce1e82ae1e4 100644
--- a/arch/x86/events/amd/ibs.c
+++ b/arch/x86/events/amd/ibs.c
@@ -421,7 +421,8 @@ static int perf_ibs_init(struct perf_event *event)
 		config |= (ldlat - 1) << IBS_OP_LDLAT_THRSH_SHIFT;
 
 		config |= IBS_OP_LDLAT_EN;
-		if (cpu_feature_enabled(X86_FEATURE_ZEN5))
+
+		if (boot_cpu_data.x86_uarch == AMD_UARCH_ZEN5)
 			config |= IBS_OP_L3MISSONLY;
 	}
 
diff --git a/arch/x86/include/asm/cpu_device_id.h b/arch/x86/include/asm/cpu_device_id.h
index c62d8fae52c3..50ea0eefcd06 100644
--- a/arch/x86/include/asm/cpu_device_id.h
+++ b/arch/x86/include/asm/cpu_device_id.h
@@ -5,13 +5,13 @@
 /*
  * Can't use <linux/bitfield.h> because it generates expressions that
  * cannot be used in structure initializers. Bitfield construction
- * here must match the union in struct cpuinfo_86:
+ * here must match the union in struct cpuinfo_x86:
  *	union {
  *		struct {
  *			__u8	x86_model;
  *			__u8	x86;
  *			__u8	x86_vendor;
- *			__u8	x86_reserved;
+ *			__u8	x86_uarch;
  *		};
  *		__u32		x86_vfm;
  *	};
@@ -19,11 +19,11 @@
 #define VFM_MODEL_BIT	0
 #define VFM_FAMILY_BIT	8
 #define VFM_VENDOR_BIT	16
-#define VFM_RSVD_BIT	24
+#define VFM_UARCH_BIT	24
 
 #define	VFM_MODEL_MASK	GENMASK(VFM_FAMILY_BIT - 1, VFM_MODEL_BIT)
 #define	VFM_FAMILY_MASK	GENMASK(VFM_VENDOR_BIT - 1, VFM_FAMILY_BIT)
-#define	VFM_VENDOR_MASK	GENMASK(VFM_RSVD_BIT - 1, VFM_VENDOR_BIT)
+#define	VFM_VENDOR_MASK	GENMASK(VFM_UARCH_BIT - 1, VFM_VENDOR_BIT)
 
 #define VFM_MODEL(vfm)	(((vfm) & VFM_MODEL_MASK) >> VFM_MODEL_BIT)
 #define VFM_FAMILY(vfm)	(((vfm) & VFM_FAMILY_MASK) >> VFM_FAMILY_BIT)
diff --git a/arch/x86/include/asm/cpufeatures.h b/arch/x86/include/asm/cpufeatures.h
index 303467a498b8..c9731a53cb3f 100644
--- a/arch/x86/include/asm/cpufeatures.h
+++ b/arch/x86/include/asm/cpufeatures.h
@@ -74,8 +74,8 @@
 #define X86_FEATURE_CYRIX_ARR		( 3*32+ 2) /* "cyrix_arr" Cyrix ARRs (= MTRRs) */
 #define X86_FEATURE_CENTAUR_MCR		( 3*32+ 3) /* "centaur_mcr" Centaur MCRs (= MTRRs) */
 #define X86_FEATURE_K8			( 3*32+ 4) /* Opteron, Athlon64 */
-#define X86_FEATURE_ZEN5		( 3*32+ 5) /* CPU based on Zen5 microarchitecture */
-#define X86_FEATURE_ZEN6		( 3*32+ 6) /* CPU based on Zen6 microarchitecture */
+// reserved, was: #define X86_FEATURE_ZEN5		( 3*32+ 5) /* CPU based on Zen5 microarchitecture */
+// reserved, was: #define X86_FEATURE_ZEN6		( 3*32+ 6) /* CPU based on Zen6 microarchitecture */
 #define X86_FEATURE_RMPOPT		( 3*32+ 7) /* Support for AMD RMPOPT instruction */
 #define X86_FEATURE_CONSTANT_TSC	( 3*32+ 8) /* "constant_tsc" TSC ticks at a constant rate */
 /* free: was #define X86_FEATURE_UP	( 3*32+ 9) * "up" SMP kernel running on UP */
@@ -314,10 +314,10 @@
 #define X86_FEATURE_SRSO_ALIAS		(11*32+25) /* AMD BTB untrain RETs through aliasing */
 #define X86_FEATURE_IBPB_ON_VMEXIT	(11*32+26) /* Issue an IBPB only on VMEXIT */
 #define X86_FEATURE_APIC_MSRS_FENCE	(11*32+27) /* IA32_TSC_DEADLINE and X2APIC MSRs need fencing */
-#define X86_FEATURE_ZEN2		(11*32+28) /* CPU based on Zen2 microarchitecture */
-#define X86_FEATURE_ZEN3		(11*32+29) /* CPU based on Zen3 microarchitecture */
-#define X86_FEATURE_ZEN4		(11*32+30) /* CPU based on Zen4 microarchitecture */
-#define X86_FEATURE_ZEN1		(11*32+31) /* CPU based on Zen1 microarchitecture */
+// reserved, was: #define X86_FEATURE_ZEN2		(11*32+28) /* CPU based on Zen2 microarchitecture */
+// reserved, was: #define X86_FEATURE_ZEN3		(11*32+29) /* CPU based on Zen3 microarchitecture */
+// reserved, was: #define X86_FEATURE_ZEN4		(11*32+30) /* CPU based on Zen4 microarchitecture */
+// reserved, was: #define X86_FEATURE_ZEN1		(11*32+31) /* CPU based on Zen1 microarchitecture */
 
 /* Intel-defined CPU features, CPUID level 0x00000007:1 (EAX), word 12 */
 #define X86_FEATURE_SHA512		(12*32+ 0) /* SHA512 instructions */
diff --git a/arch/x86/include/asm/processor.h b/arch/x86/include/asm/processor.h
index ba2e8b71a39a..71331d8ab5ec 100644
--- a/arch/x86/include/asm/processor.h
+++ b/arch/x86/include/asm/processor.h
@@ -77,6 +77,19 @@ enum x86_topology_cpu_type {
 	TOPO_CPU_TYPE_UNKNOWN,
 };
 
+/*
+ * Ordered list of uarches so that range etc checks can work.
+ */
+enum amd_uarch {
+	AMD_UARCH_UNKNOWN = 0,
+	AMD_UARCH_ZEN1,
+	AMD_UARCH_ZEN2,
+	AMD_UARCH_ZEN3,
+	AMD_UARCH_ZEN4,
+	AMD_UARCH_ZEN5,
+	AMD_UARCH_ZEN6
+};
+
 struct cpuinfo_topology {
 	// Real APIC ID read from the local APIC
 	u32			apicid;
@@ -145,7 +158,8 @@ struct cpuinfo_x86 {
 			__u8	x86;
 			/* CPU vendor */
 			__u8	x86_vendor;
-			__u8	x86_reserved;
+			/* AMD: CPU uarch number */
+			__u8	x86_uarch;
 		};
 		/* combined vendor, family, model */
 		__u32		x86_vfm;
diff --git a/arch/x86/kernel/acpi/cppc.c b/arch/x86/kernel/acpi/cppc.c
index 1c6bf56c3215..814878a9e545 100644
--- a/arch/x86/kernel/acpi/cppc.c
+++ b/arch/x86/kernel/acpi/cppc.c
@@ -257,7 +257,7 @@ int amd_get_effective_highest_perf(unsigned int cpu)
 	 * the highest performance level is set to 196.
 	 * https://bugzilla.kernel.org/show_bug.cgi?id=218759
 	 */
-	if (cpu_feature_enabled(X86_FEATURE_ZEN4)) {
+	if (boot_cpu_data.x86_uarch == AMD_UARCH_ZEN4) {
 		switch (boot_cpu_data.x86_model) {
 		case 0x70 ... 0x7f:
 			return CPPC_HIGHEST_PERF_PERFORMANCE;
@@ -268,7 +268,7 @@ int amd_get_effective_highest_perf(unsigned int cpu)
 
 	/* detect if running on heterogeneous design */
 	if (cpu_feature_enabled(X86_FEATURE_AMD_HTR_CORES)) {
-		if (cpu_feature_enabled(X86_FEATURE_ZEN5) &&
+		if (boot_cpu_data.x86_uarch == AMD_UARCH_ZEN5 &&
 		    cpu_data(cpu).topo.cpu_type == TOPO_CPU_TYPE_PERFORMANCE)
 			return CPPC_HIGHEST_PERF_PERFORMANCE;
 
@@ -301,7 +301,7 @@ int amd_get_max_frequency(unsigned int cpu)
 	enum x86_topology_cpu_type type = cpu_data(cpu).topo.cpu_type;
 	const struct amd_max_freq *max_freq = NULL;
 
-	if (cpu_feature_enabled(X86_FEATURE_ZEN6) &&
+	if (boot_cpu_data.x86_uarch == AMD_UARCH_ZEN6 &&
 	    cpu_feature_enabled(X86_FEATURE_AMD_HTR_CORES))
 		max_freq = &max_freq_zen6_client;
 
diff --git a/arch/x86/kernel/cpu/amd.c b/arch/x86/kernel/cpu/amd.c
index 9ce59bd94067..1ba328dfede8 100644
--- a/arch/x86/kernel/cpu/amd.c
+++ b/arch/x86/kernel/cpu/amd.c
@@ -366,8 +366,7 @@ static void bsp_determine_snp(struct cpuinfo_x86 *c)
 		 * instruction.
 		 */
 		if (!cpu_has(c, X86_FEATURE_HYPERVISOR) &&
-		    (cpu_feature_enabled(X86_FEATURE_ZEN3) ||
-		     cpu_feature_enabled(X86_FEATURE_ZEN4) ||
+		    (c->x86_uarch >= AMD_UARCH_ZEN3 ||
 		     cpu_feature_enabled(X86_FEATURE_RMPREAD)) &&
 		    snp_probe_rmptable_info()) {
 			cc_platform_set(CC_ATTR_HOST_SEV_SNP);
@@ -408,20 +407,20 @@ static void tsa_init(struct cpuinfo_x86 *c)
 	if (cpu_has(c, X86_FEATURE_HYPERVISOR))
 		return;
 
-	if (cpu_has(c, X86_FEATURE_ZEN3) ||
-	    cpu_has(c, X86_FEATURE_ZEN4)) {
+	if (c->x86_uarch >= AMD_UARCH_ZEN3 &&
+	    c->x86_uarch <= AMD_UARCH_ZEN4) {
 		if (x86_match_min_microcode_rev(amd_tsa_microcode))
 			setup_force_cpu_cap(X86_FEATURE_VERW_CLEAR);
 		else
 			pr_debug("%s: current revision: 0x%x\n", __func__, c->microcode);
 	} else {
-		if (!cpu_has(c, X86_FEATURE_ZEN5)) {
+		if (c->x86_uarch != AMD_UARCH_ZEN5) {
 			setup_force_cpu_cap(X86_FEATURE_TSA_SQ_NO);
 			setup_force_cpu_cap(X86_FEATURE_TSA_L1_NO);
 		}
 	}
 
-	if (!cpu_has(c, X86_FEATURE_ZEN5))
+	if (c->x86_uarch != AMD_UARCH_ZEN5)
 		setup_force_cpu_cap(X86_FEATURE_TSA_FILL_NO);
 }
 
@@ -485,13 +484,13 @@ static void bsp_init_amd(struct cpuinfo_x86 *c)
 		switch (c->x86_model) {
 		case 0x00 ... 0x2f:
 		case 0x50 ... 0x5f:
-			setup_force_cpu_cap(X86_FEATURE_ZEN1);
+			c->x86_uarch = AMD_UARCH_ZEN1;
 			break;
 		case 0x30 ... 0x4f:
 		case 0x60 ... 0x7f:
 		case 0x90 ... 0x91:
 		case 0xa0 ... 0xaf:
-			setup_force_cpu_cap(X86_FEATURE_ZEN2);
+			c->x86_uarch = AMD_UARCH_ZEN2;
 			break;
 		default:
 			goto warn;
@@ -502,11 +501,11 @@ static void bsp_init_amd(struct cpuinfo_x86 *c)
 		switch (c->x86_model) {
 		case 0x00 ... 0x0f:
 		case 0x20 ... 0x5f:
-			setup_force_cpu_cap(X86_FEATURE_ZEN3);
+			c->x86_uarch = AMD_UARCH_ZEN3;
 			break;
 		case 0x10 ... 0x1f:
 		case 0x60 ... 0xaf:
-			setup_force_cpu_cap(X86_FEATURE_ZEN4);
+			c->x86_uarch = AMD_UARCH_ZEN4;
 			break;
 		default:
 			goto warn;
@@ -519,13 +518,13 @@ static void bsp_init_amd(struct cpuinfo_x86 *c)
 		case 0x40 ... 0x4f:
 		case 0x60 ... 0x7f:
 		case 0xd0 ... 0xd7:
-			setup_force_cpu_cap(X86_FEATURE_ZEN5);
+			c->x86_uarch = AMD_UARCH_ZEN5;
 			break;
 		case 0x50 ... 0x5f:
 		case 0x80 ... 0xaf:
 		case 0xc0 ... 0xcf:
 		case 0xd8 ... 0xef:
-			setup_force_cpu_cap(X86_FEATURE_ZEN6);
+			c->x86_uarch = AMD_UARCH_ZEN6;
 			break;
 		default:
 			goto warn;
@@ -1092,16 +1091,14 @@ static void init_amd(struct cpuinfo_x86 *c)
 	if (c->x86 >= 0x17)
 		init_amd_zen_common();
 
-	if (boot_cpu_has(X86_FEATURE_ZEN1))
-		init_amd_zen1(c);
-	else if (boot_cpu_has(X86_FEATURE_ZEN2))
-		init_amd_zen2(c);
-	else if (boot_cpu_has(X86_FEATURE_ZEN3))
-		init_amd_zen3(c);
-	else if (boot_cpu_has(X86_FEATURE_ZEN4))
-		init_amd_zen4(c);
-	else if (boot_cpu_has(X86_FEATURE_ZEN5))
-		init_amd_zen5(c);
+	switch (c->x86_uarch) {
+	case AMD_UARCH_ZEN1:	init_amd_zen1(c);	break;
+	case AMD_UARCH_ZEN2:	init_amd_zen2(c);	break;
+	case AMD_UARCH_ZEN3:	init_amd_zen3(c);	break;
+	case AMD_UARCH_ZEN4:	init_amd_zen4(c);	break;
+	case AMD_UARCH_ZEN5:	init_amd_zen5(c);	break;
+	default: break;
+	}
 
 	/*
 	 * Enable workaround for FXSAVE leak on CPUs
@@ -1331,7 +1328,7 @@ void amd_check_microcode(void)
 	if (boot_cpu_data.x86_vendor != X86_VENDOR_AMD)
 		return;
 
-	if (cpu_feature_enabled(X86_FEATURE_ZEN2))
+	if (boot_cpu_data.x86_uarch == AMD_UARCH_ZEN2)
 		on_each_cpu(zenbleed_check_cpu, NULL, 1);
 }
 
diff --git a/arch/x86/kvm/svm/avic.c b/arch/x86/kvm/svm/avic.c
index 1a184d167fb5..58c739641886 100644
--- a/arch/x86/kvm/svm/avic.c
+++ b/arch/x86/kvm/svm/avic.c
@@ -1268,15 +1268,11 @@ static bool __init avic_want_avic_enabled(void)
 {
 	/*
 	 * In "auto" mode, enable AVIC by default for Zen4+ if x2AVIC is
-	 * supported (to avoid enabling partial support by default, and because
-	 * x2AVIC should be supported by all Zen4+ CPUs).  Explicitly check for
-	 * family 0x1A and later (Zen5+), as the kernel's synthetic ZenX flags
-	 * aren't inclusive of previous generations, i.e. the kernel will set
-	 * at most one ZenX feature flag.
+	 * supported (to avoid enabling partial support by default, and
+	 * because x2AVIC should be supported by all Zen4+ CPUs).
 	 */
 	if (avic == AVIC_AUTO_MODE)
-		avic = boot_cpu_has(X86_FEATURE_X2AVIC) &&
-		       (cpu_feature_enabled(X86_FEATURE_ZEN4) || boot_cpu_data.x86 >= 0x1A);
+		avic = boot_cpu_has(X86_FEATURE_X2AVIC) && boot_cpu_data.x86_uarch >= AMD_UARCH_ZEN4;
 
 	if (!avic || !npt_enabled)
 		return false;
diff --git a/drivers/cpufreq/amd-pstate.c b/drivers/cpufreq/amd-pstate.c
index aafafddc68f4..ec2257de4100 100644
--- a/drivers/cpufreq/amd-pstate.c
+++ b/drivers/cpufreq/amd-pstate.c
@@ -209,7 +209,7 @@ static int __init dmi_matched_7k62_bios_bug(const struct dmi_system_id *dmi)
 	 * broken BIOS lack of nominal_freq and lowest_freq capabilities
 	 * definition in ACPI tables
 	 */
-	if (cpu_feature_enabled(X86_FEATURE_ZEN2)) {
+	if (boot_cpu_data.x86_uarch == AMD_UARCH_ZEN2) {
 		quirks = dmi->driver_data;
 		pr_info("Overriding nominal and lowest frequencies for %s\n", dmi->ident);
 		return 1;
@@ -2322,27 +2322,35 @@ static bool amd_cppc_supported(void)
 	 * debugging purposes. Besides, it may still be possible for
 	 * the driver to work using the shared-memory mechanism.
 	 */
-	if (!cpu_feature_enabled(X86_FEATURE_CPPC)) {
-		if (cpu_feature_enabled(X86_FEATURE_ZEN2)) {
-			switch (c->x86_model) {
-			case 0x60 ... 0x6F:
-			case 0x80 ... 0xAF:
-				warn = true;
-				break;
-			}
-		} else if (cpu_feature_enabled(X86_FEATURE_ZEN3) ||
-			   cpu_feature_enabled(X86_FEATURE_ZEN4)) {
-			switch (c->x86_model) {
-			case 0x10 ... 0x1F:
-			case 0x40 ... 0xAF:
-				warn = true;
-				break;
-			}
-		} else if (cpu_feature_enabled(X86_FEATURE_ZEN5)) {
+	if (cpu_feature_enabled(X86_FEATURE_CPPC))
+		goto skip;
+
+	switch (boot_cpu_data.x86_uarch) {
+	case AMD_UARCH_ZEN2:
+		switch (c->x86_model) {
+		case 0x60 ... 0x6F:
+		case 0x80 ... 0xAF:
+			warn = true;
+			break;
+		}
+		break;
+	case AMD_UARCH_ZEN3:
+	case AMD_UARCH_ZEN4:
+		switch (c->x86_model) {
+		case 0x10 ... 0x1F:
+		case 0x40 ... 0xAF:
 			warn = true;
+			break;
 		}
+		break;
+	case AMD_UARCH_ZEN5:
+		warn = true;
+		break;
+	default:
+		break;
 	}
 
+skip:
 	if (warn)
 		pr_warn_once("The CPPC feature is supported but currently disabled by the BIOS.\n"
 					"Please enable it if your BIOS has the CPPC option.\n");
@@ -2368,7 +2376,7 @@ static void __init amd_pstate_init_epp_values(void)
 	const struct amd_pstate_epp_soc *soc;
 
 	if (!id || !id->driver_data) {
-		if (cpu_feature_enabled(X86_FEATURE_ZEN6) &&
+		if (boot_cpu_data.x86_uarch == AMD_UARCH_ZEN6 &&
 		    cpu_feature_enabled(X86_FEATURE_AMD_HTR_CORES))
 			pr_warn_once("No EPP tunings found for platform\n");
 		return;
diff --git a/drivers/crypto/ccp/sev-dev.c b/drivers/crypto/ccp/sev-dev.c
index 12b7474f623b..5d54b3f5807b 100644
--- a/drivers/crypto/ccp/sev-dev.c
+++ b/drivers/crypto/ccp/sev-dev.c
@@ -3586,12 +3586,15 @@ static int get_v2_svn(struct sev_device *sev)
 static bool sev_firmware_allows_es(struct sev_device *sev)
 {
 	/* Documented in AMD-SB-3023 */
-	if (boot_cpu_has(X86_FEATURE_ZEN4) || boot_cpu_has(X86_FEATURE_ZEN3))
+	switch (boot_cpu_data.x86_uarch) {
+	case AMD_UARCH_ZEN3:
+	case AMD_UARCH_ZEN4:
 		return get_v1_svn(sev) < 0x1b;
-	else if (boot_cpu_has(X86_FEATURE_ZEN5))
+	case AMD_UARCH_ZEN5:
 		return get_v2_svn(sev) < 0x4;
-	else
+	default:
 		return true;
+	}
 }
 
 int sev_firmware_supported_vm_types(void)
diff --git a/drivers/iommu/amd/init.c b/drivers/iommu/amd/init.c
index f2b5e8f5e181..a090d511392c 100644
--- a/drivers/iommu/amd/init.c
+++ b/drivers/iommu/amd/init.c
@@ -1763,13 +1763,8 @@ static int __init init_iommu_from_acpi(struct amd_iommu *iommu,
  */
 static bool __init amd_iommu_force_max_dev_table(void)
 {
-	if (boot_cpu_data.x86 >= 0x17 && boot_cpu_data.x86 <= 0x1a) {
-		if (cpu_feature_enabled(X86_FEATURE_ZEN6))
-			return false;
-		else
-			return true;
-	}
-	return false;
+	return boot_cpu_data.x86_uarch >= AMD_UARCH_ZEN1 &&
+	       boot_cpu_data.x86_uarch <= AMD_UARCH_ZEN5;
 }
 
 /* Allocate PCI segment data structure */
diff --git a/drivers/platform/x86/amd/pmc/mp1_stb.c b/drivers/platform/x86/amd/pmc/mp1_stb.c
index af9ecec532f0..c76afaddfbbd 100644
--- a/drivers/platform/x86/amd/pmc/mp1_stb.c
+++ b/drivers/platform/x86/amd/pmc/mp1_stb.c
@@ -245,7 +245,7 @@ static const struct file_operations amd_stb_debugfs_fops_v2 = {
 
 static void amd_stb_update_args(struct amd_pmc_dev *dev)
 {
-	if (cpu_feature_enabled(X86_FEATURE_ZEN5))
+	if (boot_cpu_data.x86_uarch == AMD_UARCH_ZEN5) {
 		switch (boot_cpu_data.x86_model) {
 		case 0x44:
 			dev->stb_arg.msg = AMD_GNR_REGISTER_MESSAGE;
@@ -254,6 +254,7 @@ static void amd_stb_update_args(struct amd_pmc_dev *dev)
 			return;
 		default:
 			break;
+		}
 	}
 
 	dev->stb_arg.msg = AMD_S2D_REGISTER_MESSAGE;
@@ -266,7 +267,7 @@ static bool amd_is_stb_supported(struct amd_pmc_dev *dev)
 	switch (dev->cpu_id) {
 	case AMD_CPU_ID_YC:
 	case AMD_CPU_ID_CB:
-		if (cpu_feature_enabled(X86_FEATURE_ZEN5) && boot_cpu_data.x86_model == 0x44)
+		if (boot_cpu_data.x86_uarch == AMD_UARCH_ZEN5 && boot_cpu_data.x86_model == 0x44)
 			dev->stb_arg.s2d_msg_id = 0x9B;
 		else
 			dev->stb_arg.s2d_msg_id = 0xBE;
diff --git a/tools/arch/x86/include/asm/cpufeatures.h b/tools/arch/x86/include/asm/cpufeatures.h
index 303467a498b8..c9731a53cb3f 100644
--- a/tools/arch/x86/include/asm/cpufeatures.h
+++ b/tools/arch/x86/include/asm/cpufeatures.h
@@ -74,8 +74,8 @@
 #define X86_FEATURE_CYRIX_ARR		( 3*32+ 2) /* "cyrix_arr" Cyrix ARRs (= MTRRs) */
 #define X86_FEATURE_CENTAUR_MCR		( 3*32+ 3) /* "centaur_mcr" Centaur MCRs (= MTRRs) */
 #define X86_FEATURE_K8			( 3*32+ 4) /* Opteron, Athlon64 */
-#define X86_FEATURE_ZEN5		( 3*32+ 5) /* CPU based on Zen5 microarchitecture */
-#define X86_FEATURE_ZEN6		( 3*32+ 6) /* CPU based on Zen6 microarchitecture */
+// reserved, was: #define X86_FEATURE_ZEN5		( 3*32+ 5) /* CPU based on Zen5 microarchitecture */
+// reserved, was: #define X86_FEATURE_ZEN6		( 3*32+ 6) /* CPU based on Zen6 microarchitecture */
 #define X86_FEATURE_RMPOPT		( 3*32+ 7) /* Support for AMD RMPOPT instruction */
 #define X86_FEATURE_CONSTANT_TSC	( 3*32+ 8) /* "constant_tsc" TSC ticks at a constant rate */
 /* free: was #define X86_FEATURE_UP	( 3*32+ 9) * "up" SMP kernel running on UP */
@@ -314,10 +314,10 @@
 #define X86_FEATURE_SRSO_ALIAS		(11*32+25) /* AMD BTB untrain RETs through aliasing */
 #define X86_FEATURE_IBPB_ON_VMEXIT	(11*32+26) /* Issue an IBPB only on VMEXIT */
 #define X86_FEATURE_APIC_MSRS_FENCE	(11*32+27) /* IA32_TSC_DEADLINE and X2APIC MSRs need fencing */
-#define X86_FEATURE_ZEN2		(11*32+28) /* CPU based on Zen2 microarchitecture */
-#define X86_FEATURE_ZEN3		(11*32+29) /* CPU based on Zen3 microarchitecture */
-#define X86_FEATURE_ZEN4		(11*32+30) /* CPU based on Zen4 microarchitecture */
-#define X86_FEATURE_ZEN1		(11*32+31) /* CPU based on Zen1 microarchitecture */
+// reserved, was: #define X86_FEATURE_ZEN2		(11*32+28) /* CPU based on Zen2 microarchitecture */
+// reserved, was: #define X86_FEATURE_ZEN3		(11*32+29) /* CPU based on Zen3 microarchitecture */
+// reserved, was: #define X86_FEATURE_ZEN4		(11*32+30) /* CPU based on Zen4 microarchitecture */
+// reserved, was: #define X86_FEATURE_ZEN1		(11*32+31) /* CPU based on Zen1 microarchitecture */
 
 /* Intel-defined CPU features, CPUID level 0x00000007:1 (EAX), word 12 */
 #define X86_FEATURE_SHA512		(12*32+ 0) /* SHA512 instructions */
-- 
2.53.0


-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
