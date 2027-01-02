Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798875402;
	b=u2iQQMxuYFYFnoj12TMM3FfjzOnR+nPhpJChVnEtM/7yrbDLSGwozHX7ez+zhr2K2IkQ
	 zhxOpC7RCEEgwvlYdJtoyK7Z0CPhHqcWYKqm+2fOjPrw+boVJeslZg4uZlXzoo1Sz2kdU
	 XqeEnl/jxCim9c1CgZxgse2VfLKuDAsQgiveGk1h/CBd76ZOwSZr00eZaEmVR8aMyafda
	 +RueyFwF9iGTi3kX0YBn+1bnxhW+nu43mKPuZx7Syky/jBMD6K1OqnEdaR2TwX+DKtK3F
	 D/dtWXOh47jFEyhYAlGXbk/9u5xH2Ud9sxbynwoo8hCQQnk6qVce2e8I1SLzgy5Gviw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798875402;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YTLTZW036H/1n8CY+oJ5I1o5RRBh7+TZlAE13b39Glg=;
	b=jKjkhq9QaI6s8xiHfUOHqwXCek7E46YKrPad2WzoIiyaxlezlOCiV0JqT9y+0zeU1VAP
	 hk+xCj15tNZhc6zPol2+EvbyjhEXKcF4WvtDrX7bDoplmXmixoQxCEYeEDb9piw2obW9L
	 6exqVI2/+2ZIbnTmH1rYUQa/Y5wqLCVvk2lKLMUA1oJQ3JX8yLHbANWTMidRzhjDGCvFg
	 sxQ+yllgKq0OAtGOp8SteLXzl0qdThannKD1a4XOP4XiaE/t04mUtOykd7WUVznKfnKG+
	 OqItqfAEai/QHyzDVAQmrXzXyo0E7tgjrTYqQcRK3wp4AW54r2GIL5fhz7nFXr5liQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfEpAXMu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CF1E606A684;
	Sat,  2 Jan 2027 07:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfEpAXMu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2CBB1F000CA;
	Sat,  2 Jan 2027 07:36:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798875402;
	bh=YTLTZW036H/1n8CY+oJ5I1o5RRBh7+TZlAE13b39Glg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OfEpAXMuFSu8sEH3ENlFxcO+M1HrQbcaEshFsUd4/NJ6P6JC9ZWUcRjZetQIO9yZ7
	 bBYkm3NSndXMOtU2sZTB/9P1lFa0Lud/agMA5C5n0z4NSYabcy0VPDtZ815NTnvdgO
	 wU3TjKp9PXOdIj0IiFAgs0XW2CqbLxtoCu1nulo9SHuxDsIzFE1X0SvTLyTVGpIsBw
	 Y8vzfAMX8qRnoz5iXUOHnOTb90+bS3ddqY5cwjdPlEr31/yPS2L2KBdMa4d6xLux23
	 jLd/TNENRET1uEv3FHr0LSxKeVP+LhvpKLmygA5OyJoJyt3D4+Dv2jJEKCuORmOLoo
	 Ty06XvyAgc4ag==
Message-ID: <sashiko-outbox-295246@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] x86/cpu: Make AMD uarch detection better
Reply-To: sashiko-reviews@lists.linux.dev
To: "Borislav Petkov" <bp@alien8.de>, x86-ML <x86@kernel.org>
Cc: "Sohil Mehta" <sohil.mehta@intel.com>, "Sean Christopherson" <seanjc@google.com>, "Dave
 Hansen" <dave.hansen@linux.intel.com>, =?utf-8?b?THVjaywgVG9ueQ==?= <tony.luck@intel.com>, kvm@vger.kernel.org, linux-crypto@vger.kernel.org
In-Reply-To: <20270102072055.GBazilVyz3GY5i8bBj@fat_crate.local>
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
 <20270102072055.GBazilVyz3GY5i8bBj@fat_crate.local>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 07:36:41 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] iommu/amd: amd_iommu_force_max_dev_table() breaks
  Hygon/unlisted AMD
- [Medium] x86/sev: bsp_determine_snp() omits Zen4 cap and bypasses
  RMPREAD
- [Medium] KVM: SVM: avic_want_avic_enabled() drops family 0x1A+
  fallback
- [Medium] x86/cpu: x86_uarch in x86_vfm union corrupts x86_vfm on AMD
  CPUs
- [Low] perf/x86/amd: amd_pmu_event_map() drops family 0x19/0x1a
  fallbacks
--

commit ca4de9510e088a4a7e57339781fcd5136ee5ac13
Author: Borislav Petkov <bp@alien8.de>

x86/cpu: Make AMD uarch detection better

This commit replaces the synthetic X86_FEATURE_ZEN* feature flags with
an ordered enum amd_uarch stored in struct cpuinfo_x86::x86_uarch and
converts callers across x86, KVM, cpufreq, CCP, AMD IOMMU, and AMD PMC
to use it.

Link: https://lore.kernel.org/r/20261022040047.GDatmKb9L_fwqBGQ0_@fat_crate=
.local

> diff --git a/arch/x86/events/amd/core.c b/arch/x86/events/amd/core.c
> index fc00cd6d8ea64..0f59f550edd46 100644
> --- a/arch/x86/events/amd/core.c
> +++ b/arch/x86/events/amd/core.c
> @@ -291,13 +291,13 @@ static const u64 amd_zen4_perfmon_event_map[PERF_CO=
UNT_HW_MAX] =3D
> =20
>  static u64 amd_pmu_event_map(int hw_event)
>  {
> -	if (cpu_feature_enabled(X86_FEATURE_ZEN4) || boot_cpu_data.x86 >=3D 0x1=
a)
> +	if (boot_cpu_data.x86_uarch >=3D AMD_UARCH_ZEN4)
>  		return amd_zen4_perfmon_event_map[hw_event];
> =20
> -	if (cpu_feature_enabled(X86_FEATURE_ZEN2) || boot_cpu_data.x86 >=3D 0x1=
9)
> +	if (boot_cpu_data.x86_uarch >=3D AMD_UARCH_ZEN2)
>  		return amd_zen2_perfmon_event_map[hw_event];
> =20
> -	if (cpu_feature_enabled(X86_FEATURE_ZEN1))
> +	if (boot_cpu_data.x86_uarch >=3D AMD_UARCH_ZEN1)
>  		return amd_zen1_perfmon_event_map[hw_event];
> =20
>  	return amd_perfmon_event_map[hw_event];

[Severity: Low]
Does dropping the family >=3D 0x1a and >=3D 0x19 fallbacks regress generic
perf event mapping on unlisted or future AMD CPUs?

On unlisted Family 0x19/0x1a models and future Family >=3D 0x1b CPUs,
bsp_init_amd() leaves boot_cpu_data.x86_uarch at AMD_UARCH_UNKNOWN (0).
All three uarch checks then evaluate to false and amd_pmu_event_map()
falls back to the pre-Zen amd_perfmon_event_map instead of the Zen2 or
Zen4 event maps.

[ ... ]

> diff --git a/arch/x86/include/asm/processor.h b/arch/x86/include/asm/proc=
essor.h
> index ba2e8b71a39a6..71331d8ab5ecc 100644
> --- a/arch/x86/include/asm/processor.h
> +++ b/arch/x86/include/asm/processor.h

[ ... ]

> @@ -145,7 +158,8 @@ struct cpuinfo_x86 {
>  			__u8	x86;
>  			/* CPU vendor */
>  			__u8	x86_vendor;
> -			__u8	x86_reserved;
> +			/* AMD: CPU uarch number */
> +			__u8	x86_uarch;
>  		};
>  		/* combined vendor, family, model */
>  		__u32		x86_vfm;

[Severity: Medium]
Can placing x86_uarch inside the x86_vfm union corrupt x86_vfm on AMD
Zen1..Zen6 CPUs?

bsp_init_amd() writes non-zero enum amd_uarch values into c->x86_uarch,
which populates bits 24..31 of c->x86_vfm.  Because VFM_MAKE() leaves
those upper bits zero, c->x86_vfm no longer matches
VFM_MAKE(X86_VENDOR_AMD, family, model), and relative model ordering
within a family is inverted (for example, Family 0x17 Model 0x50 on
Zen1 sorts below Model 0x30 on Zen2).

Could x86_uarch use the existing amd_unused byte outside the x86_vfm
union instead?

[ ... ]

> diff --git a/arch/x86/kernel/cpu/amd.c b/arch/x86/kernel/cpu/amd.c
> index 9ce59bd940679..1ba328dfede80 100644
> --- a/arch/x86/kernel/cpu/amd.c
> +++ b/arch/x86/kernel/cpu/amd.c
> @@ -366,8 +366,7 @@ static void bsp_determine_snp(struct cpuinfo_x86 *c)
>  		 * instruction.
>  		 */
>  		if (!cpu_has(c, X86_FEATURE_HYPERVISOR) &&
> -		    (cpu_feature_enabled(X86_FEATURE_ZEN3) ||
> -		     cpu_feature_enabled(X86_FEATURE_ZEN4) ||
> +		    (c->x86_uarch >=3D AMD_UARCH_ZEN3 ||
>  		     cpu_feature_enabled(X86_FEATURE_RMPREAD)) &&
>  		    snp_probe_rmptable_info()) {
>  			cc_platform_set(CC_ATTR_HOST_SEV_SNP);

[Severity: Medium]
Should this also cap the range at c->x86_uarch <=3D AMD_UARCH_ZEN4?

Without an upper bound, Zen5 and later CPUs satisfy
c->x86_uarch >=3D AMD_UARCH_ZEN3 and bypass the X86_FEATURE_RMPREAD
requirement.  If RMPREAD is absent or disabled (for example with
clearcpuid=3Drmpread), bsp_determine_snp() still sets
CC_ATTR_HOST_SEV_SNP and get_rmpentry() falls back to parsing raw RMP
entries with the Zen3/Zen4-specific struct rmpentry_raw bitfields.

[ ... ]

> diff --git a/arch/x86/kvm/svm/avic.c b/arch/x86/kvm/svm/avic.c
> index 1a184d167fb58..58c7396418862 100644
> --- a/arch/x86/kvm/svm/avic.c
> +++ b/arch/x86/kvm/svm/avic.c
> @@ -1268,15 +1268,11 @@ static bool __init avic_want_avic_enabled(void)
>  {
>  	/*
>  	 * In "auto" mode, enable AVIC by default for Zen4+ if x2AVIC is
> -	 * supported (to avoid enabling partial support by default, and because
> -	 * x2AVIC should be supported by all Zen4+ CPUs).  Explicitly check for
> -	 * family 0x1A and later (Zen5+), as the kernel's synthetic ZenX flags
> -	 * aren't inclusive of previous generations, i.e. the kernel will set
> -	 * at most one ZenX feature flag.
> +	 * supported (to avoid enabling partial support by default, and
> +	 * because x2AVIC should be supported by all Zen4+ CPUs).
>  	 */
>  	if (avic =3D=3D AVIC_AUTO_MODE)
> -		avic =3D boot_cpu_has(X86_FEATURE_X2AVIC) &&
> -		       (cpu_feature_enabled(X86_FEATURE_ZEN4) || boot_cpu_data.x86 >=
=3D 0x1A);
> +		avic =3D boot_cpu_has(X86_FEATURE_X2AVIC) && boot_cpu_data.x86_uarch >=
=3D AMD_UARCH_ZEN4;
> =20
>  	if (!avic || !npt_enabled)
>  		return false;

[Severity: Medium]
Will removing the boot_cpu_data.x86 >=3D 0x1A fallback silently disable
AVIC in auto mode on unlisted Family 0x1A or future Family >=3D 0x1B CPUs?

On those CPUs, bsp_init_amd() leaves boot_cpu_data.x86_uarch at
AMD_UARCH_UNKNOWN (0), so the check evaluates to false even when
X86_FEATURE_X2AVIC is present.  svm_hardware_setup() then disables
APICv, IPI virtualization, and AVIC hooks unless avic=3D1 is forced.

[ ... ]

> diff --git a/drivers/iommu/amd/init.c b/drivers/iommu/amd/init.c
> index f2b5e8f5e1811..a090d511392cf 100644
> --- a/drivers/iommu/amd/init.c
> +++ b/drivers/iommu/amd/init.c
> @@ -1763,13 +1763,8 @@ static int __init init_iommu_from_acpi(struct amd_=
iommu *iommu,
>   */
>  static bool __init amd_iommu_force_max_dev_table(void)
>  {
> -	if (boot_cpu_data.x86 >=3D 0x17 && boot_cpu_data.x86 <=3D 0x1a) {
> -		if (cpu_feature_enabled(X86_FEATURE_ZEN6))
> -			return false;
> -		else
> -			return true;
> -	}
> -	return false;
> +	return boot_cpu_data.x86_uarch >=3D AMD_UARCH_ZEN1 &&
> +	       boot_cpu_data.x86_uarch <=3D AMD_UARCH_ZEN5;
>  }

[Severity: High]
Does switching amd_iommu_force_max_dev_table() to an x86_uarch range
disable the CVE-2024-21963 mitigation on Hygon Family 0x18 and unlisted
AMD Family 0x17..0x1a CPUs?

bsp_init_hygon() never populates c->x86_uarch, and unlisted AMD models
in families 0x17..0x1a also leave it at AMD_UARCH_UNKNOWN (0) in
bsp_init_amd().  Those systems previously matched the 0x17..0x1a family
check, but now return false here, so alloc_pci_segment() sizes the
device table below SZ_2M and leaves the host exposed to out-of-bounds
DTE fetches (as well as kdump device-table size mismatches).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102072055.GBaz=
ilVyz3GY5i8bBj@fat_crate.local?part=3D1
