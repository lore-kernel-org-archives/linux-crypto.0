Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936373;
	b=Azi7QZyaOM0TO8H4hFOsJAuLBxgmjn2DcchfiIAbNVjs4ZK55hbadBzrfypCWpyX6dPP
	 Kkc/uWjJ+qYY0dD4KDoJMMuNbbPOARU1A/db5aQnjYk8j6hGX7+Qtba1mrjss8U+VOVyD
	 3R6IEXP2UGe/UOgFEPFYXvt0Fw9h+i/hoVxwaTZITYJutg6s2lXqXnIv4yOL0UFqD1aRS
	 ZdU/d6jcEZYVOzgVzZDqZkA+EaGIaIiVLtAcdh/mscfQtsEGp50mTInSo03ERPO+NHO0c
	 Vv9frbJUYZo+8piN/QGhWkxw4aYwCM0bnII/fLkFnEkQfN2EGdAAw+/f0Z1denMralw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936373;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=8IKxxehqfKgkGO7bWFXYRpzU5C4/cvsBbmlkf9NqzMo=;
	b=qWXxs8FW9FA85CFKZaf00CYupwm3Mbq1BAB7M0h/glDPtaie/uzkfvr9tjbNMooxovRr
	 NAVLNYxMNk31+sLL2oxi2rk0UFDuSGrtOOAQ9gK0m7n4gmE77CsirUQ/oflq+tXiTsIZ0
	 MloT0LYm6AqXcDbeBu1cWSqwbXCxhLFd8XXGehVr2up3/UY/Vml+45xVbp2U+ADbCgu+d
	 7Q/tJZ2Mjalab9sqkz9eW4tadWGibu8pj+uUEHJUaFUrD7AtIkaShdwLFS6zICnB7kELH
	 Mpk98Yq3S2o2mityU1+mfxo1Z6N/nNY4JVCUr+DD1PMC0j8y+z4NG+yg3sBZbUTPVEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="etV5/+Fx";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8382606A31A;
	Thu, 10 Dec 2026 20:59:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etV5/+Fx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 617A61F0092B;
	Thu, 10 Dec 2026 20:59:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796936373;
	bh=8IKxxehqfKgkGO7bWFXYRpzU5C4/cvsBbmlkf9NqzMo=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=etV5/+FxtkD0x/L20gZnbYjkQFnr1HK5aUPsS6HrvfsrwkvPRYTy0D2k5lMuE+jJz
	 MxwsL0ChS7kArUPKpAtMYKF+qsLWato9sS2ipbXWk/WVtzkNw5jSJoHUY7lcp5+ThS
	 6bcApPESm6nxomJnpF8sGKpBtHGWvBf9O8l0DWz2CS2hTRynySfAStuqVx/21plK/+
	 qcHp8xnyWkMimL5J6T5TG7QgVUbnSzOGUkxGYJA1FIrKnLK5eO2dRs0wdxrm09OPY+
	 6knQyQ2Ox7CUjiGbAEcgsh6OWSmN4Gc7kohBsFCLoaHNETlPAP1AFIlQvqOJBba82d
	 gdv0TYHBenBBg==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 90154198003A;
	Thu, 10 Dec 2026 15:59:30 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Thu, 10 Dec 2026 15:59:30 -0500
X-ME-Sender: <xms:rhIbaxwRn7SwY99Fclv8-IatY8X-xIz4d9k2-O6k0vA22GzqxeVO8A>
    <xme:rhIba8FEeLryxVLJaNbYTCJlSDIjQhhgNOSmskaHm_1Qi8paEwa0ZJqhN40lTufBH
    hQGPsDUWtOo0Rer7cvgmS8nJaX9BNjIjxxq5GCH8DreqIRK0HVfNtxI>
X-ME-Proxy-Cause: dmFkZTFeGNSxjeQFZF+rrjBtHKuHGKm6E73hBcnNByJpAFwjYmxY5Haa14uol5VEIFBX+b
    bPYDv8EZB588SaaES8JLXAuljI6Vm6mIJk6ERAmo2GlwdJU3RtxhNVS5l0HSfqCZTa1o+B
    UMTXAXgMCsCAg4CLu0HhMIwAo6Y+sFLy/5/K57v1KoqOWxYQ8BZDD3jalikzj7paD9T9PI
    4Mi8m57gMPvgfKqzyqixNrmawruA1eDjEE6mAfibhv7Rj4vAEZMA5ReP+uyLIAm0NlTuv7
    WjO0Xn6tR178S8NwBZ07k6yn3waWAgfd1dKDZenE3Ev64goKmx/0Y8odL92YUGuFpkxFBr
    j9qq3QmwVdDJtI3ND87C1VNV735JRjYK30XXCMFwBTscVhffQE55+AT4+AcyIQ356jwk3a
    39woWnyX5vDJHR1K8TlCrTTq+WBYJgyU5HmXRiDld4y3k7ObSKML81cCq4sIU2SqxoKaBi
    vek0dM/m9UNwlHnkglN95KNzKAOvxF/VuPM7JwH5M2SJ7fDXaT9Us5TdLiEHpe/B4oocsb
    ekGwzvG6OGHGc9hDV2ycJq/e309wfMYbOxKEQBl3a8QkLf3L/MCpbyPo8vfdDMQsJGYm3u
    nfU1bO/W3GRXc43fAfZi9I4imA7O7/Nx8weaXfU0Nqrfdtv4fpS4ehMF/BgQ
X-ME-Proxy: <xmx:shIba7xP8eL--IKJ8tOao9uASQCFUxD8J257LVBxZv3lLo_UdAxEkQ>
    <xmx:shIba4LOAvq_XfSNe69274GJ7KsVuinQ15RDqdGnvtOuVtIk6bz_TA>
    <xmx:shIbay7KvmyoXw59OTBd2oYBZt7DuVeOnKviEo9KSZt_tcuhX7qw1w>
    <xmx:shIba3k57Amxo3rxJUQOS920Kc7gQMNhv8-SgAZR8T18_FErRbYr6g>
    <xmx:shIba8KHC_uPbLqaTBs-jJiKvB6MzZmg2VGBPgqQ0rC-Jx9ymnuuw4z_>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 57001F80093; Thu, 10 Dec 2026 15:59:26 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 21:59:06 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Eric Biggers" <ebiggers@kernel.org>
Cc: "Saurabh Singh Sengar" <ssengar@linux.microsoft.com>,
 "Jason A . Donenfeld" <Jason@zx2c4.com>, linux-crypto@vger.kernel.org,
 "Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>,
 "Borislav Petkov" <bp@alien8.de>,
 "Dave Hansen" <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H . Peter Anvin" <hpa@zytor.com>, "Luis Chamberlain" <mcgrof@kernel.org>,
 "Petr Pavlu" <petr.pavlu@suse.com>, "Daniel Gomez" <da.gomez@kernel.org>,
 "Sami Tolvanen" <samitolvanen@google.com>,
 "Aaron Tomlin" <atomlin@atomlin.com>, linux-modules@vger.kernel.org,
 "Peter Zijlstra" <peterz@infradead.org>,
 "Mark Rutland" <mark.rutland@arm.com>, linux-kernel@vger.kernel.org,
 ssengar@microsoft.com, srivatsa@csail.mit.edu, jloeser@linux.microsoft.com
Message-Id: <8010a7e2-4ae4-41bb-9c20-637187a482b6@app.fastmail.com>
In-Reply-To: <20261210192427.GC1623288@google.com>
References: <20261210163806.1246348-2-ssengar@linux.microsoft.com>
 <20261210183100.GA1623288@google.com>
 <axrzOgmhllba6ahx@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
 <9e2aa4dc-0bfd-4491-94e9-45b8823352a6@app.fastmail.com>
 <20261210192427.GC1623288@google.com>
Subject: Re: [RFC PATCH] lib/crypto, lib/crc: Select optimized code before SMP bringup
 on x86
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Thu, 10 Dec 2026, at 20:24, Eric Biggers wrote:
> On Thu, Dec 10, 2026 at 07:55:42PM +0100, Ard Biesheuvel wrote:
>> 
>> 
>> On Thu, 10 Dec 2026, at 19:45, Saurabh Singh Sengar wrote:
>> > On Thu, Dec 10, 2026 at 06:31:00PM +0000, Eric Biggers wrote:
>> >> On Thu, Dec 10, 2026 at 08:38:07AM -0800, Saurabh Sengar wrote:
>> >> > The CRC and crypto library initcalls enable static keys and update
>> >> > static calls according to the CPU features. As subsys_initcall()s they
>> >> > run after the secondary CPUs are up, and on x86 each of these updates
>> >> > does up to three broadcast IPIs to synchronize all CPUs.
>> >> > 
>> >> > On a 640 vCPU Hyper-V guest (AMD EPYC 9965) that is about 170
>> >> > broadcasts, and the library initcalls take about 250ms in total:
>> >> > 
>> >> >   sha256_mod_init()        41ms
>> >> >   sha1_mod_init()          37ms
>> >> >   sha512_mod_init()        35ms
>> >> >   crc32_mod_init()         24ms
>> >> >   crc64_mod_init()         24ms
>> >> >   aes_mod_init()           21ms
>> >> >   chacha_mod_init()        18ms
>> >> >   gf128hash_mod_init()     17ms
>> >> >   crc_t10dif_mod_init()    12ms
>> >> >   poly1305_mod_init()      12ms
>> >> >   blake2s_mod_init()        9ms
>> >> > 
>> >> > On x86 the boot CPU's features are known once arch_cpu_finalize_init()
>> >> > has run, and the alternatives are already applied based on them before
>> >> > the secondary CPUs are started. So these initcalls can also run before
>> >> > SMP bringup, when code patching only has to synchronize the boot CPU.
>> >> > The x86 perf code already updates static calls from an early_initcall().
>> >> > 
>> >> > Add cpu_feature_initcall(), which is an early_initcall() if the
>> >> > architecture selects ARCH_HAS_EARLY_CPU_FEATURES, and a
>> >> > subsys_initcall() otherwise. So nothing changes for modules or for
>> >> > other architectures. Select it on x86 and use it for the lib/crypto
>> >> > and lib/crc initcalls that select optimized code. The ML-DSA initcall
>> >> > only runs the FIPS self-test, so it stays a subsys_initcall(). The
>> >> > libgf128hash initcall still runs before the libaes one, as libaes
>> >> > expects.
>> >> > 
>> >> > With this change the library initcalls take less than 2ms, and all
>> >> > initcalls are done 263ms earlier.
>> >> > 
>> >> > Signed-off-by: Saurabh Sengar <ssengar@linux.microsoft.com>
>> >> > ---
>> >> > On x86 this selects the code from the boot CPU's features, rather than
>> >> > from the features common to all CPUs up at boot. I don't think that
>> >> > matters: the alternatives are already applied from the boot CPU's
>> >> > features, the secondary CPUs set XCR0 from them, and a CPU brought
>> >> > online after these initcalls was never checked either. But please let
>> >> > me know if CPUs with fewer features than the boot CPU are meant to be
>> >> > supported.
>> >> > 
>> >> > My patch to batch the static call text pokes on x86 [1] gets all
>> >> > initcalls done about 108ms earlier here on its own. With this patch
>> >> > applied it makes no measurable difference on this guest (3435ms vs
>> >> > 3440ms, mean of five boots each), though it may still help elsewhere.
>> >> > 
>> >> > [1] https://lore.kernel.org/r/20261209183846.1067377-2-ssengar@linux.microsoft.com
>> >> 
>> >> I agree with the premise of making these run earlier.  However, this
>> >> patch overlooks that most the crypto and CRC code uses kernel-mode FPU
>> >> sections, which need to be considered as well.
>> >> 
>> >> In most kernels the requirement is just that the code functions
>> >> correctly: either irq_fpu_usable() needs to return false, or it needs to
>> >> return true and kernel-mode FPU needs to work as expected.
>> >> 
>> >> However, the FIPS self-tests are in these initcalls too (for certain
>> >> algorithms like aes, sha256, sha512).  For kernels booted with fips=1,
>> >> kernel-mode FPU does need to be usable in the initcall, as the optimized
>> >> code is supposed to be what is tested.
>> >> 
>> >> Anyway, I'll look at the details of this patch and whether there's any
>> >> interaction with the FPU initialization code.  Just it seems this was
>> >> not considered at all yet.
>> >> 
>> >> - Eric
>> >
>> >
>> > Thanks, I should have covered this in the changelog.
>> >
>> > I boot tested an earlier version of this patch with fips=1 on the same
>> > guest, and it came up without any warnings or panics. 
>> >
>> > Here's my undersatnding:
>> > On x86, arch_cpu_finalize_init() calls fpu__init_system() and
>> > fpu__init_cpu() from start_kernel(), and fpu__init_cpu() sets
>> > kernel_fpu_allowed on the boot CPU. So kernel-mode FPU is already set
>> > up before do_pre_smp_initcalls() runs.
>> >
>> 
>> We should be using alternatives patching based on [synthetic] CPU features
>> rather than static keys if we want the patching to occur earlier. When the
>> algorithm gets registered is not the problem here, it's the static call
>> updates, which are redundant in many cases.
>> 
>> E.g., cpu_feature_enabled(X86_FEATURE_FOO) will be patched before SMP init
>> into the right instruction, and so it can be called directly from the glue
>> code. No need to wrap it in a static key.
>> 
>> There may be more complex logic that we cannot express in the same manner
>> today, but we could add synthetic CPU features for those.
>
> For a single X86_FEATURE_* flag check that works great, but it is very
> common for multiple flags to be checked together.  Just to give one
> example, some of the CRC code is conditional on: PCLMULQDQ && VPCLMULQDQ
> && AVX2 && AVX512BW && AVX512VL && !PREFER_YMM.  The AES code checks
> even more, as it has to check for AES-NI and VAES too.  There are also a
> couple cases where the model number is checked.
>
> So taken literally, as I understand it, this suggestion would result in
> 10+ new synthetic CPU features for various combinations, including ones
> like
> X86_CPU_FEATURE_AESNI_VAES_PCLMULQDQ_VPCLMULQDQ_AVX2_AVX512BW_AVX512VL_BMI2_ZMM.
>
> We could simplify a bit by taking in to account what real CPUs actually
> have (e.g., that one could maybe be "VAES_AVX512", and the CRC code
> could check it even though it doesn't actually need the AES part).
>
> But it seems it would get out of hand quickly.
>
> Not sure if you had something else in mind.
>

Yeah that goes a bit beyond what I was anticipating.

I do wonder if the codegen really suffers that much from simply using
more complex cpu_feature() expressions, especially when they are all
ANDed together. _static_cpu_has() resolves to a NOP for the 'yes' case,
and a JMP for the 'no' case, and so there would just be a sequence of
NOPs rather than a single one.

I had Claude code up a cpu_features_enabled() [plural] implementation
that takes up to 12 feature identifiers and takes the logical AND of
all of them. It's a lot of macro soup in the implementation, but it
looks idiomatic and works fine, so that might be another thing we might
consider.

Playing with initcall levels is not the right approach here IMO.



