Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930670;
	b=XgZbSOjPQeRLaXenaikdWWMchqJmw/9aCW8Lt7nnTbyPNI/3X3w3S8z8QXwGAatXLMad
	 qI1qwNrY8RkerHg8qjOavs41IgavmKsyvZM0Vt4oHDEXRqwxOxCVokcb1Y8TME7jolC3T
	 91Av7T7BQMZKMk5K7LoVYFqsxilr5v0cUBP+1YVVNUNRKePe93XiMrbxcQTqv4Mn2xH9p
	 a8VnbkaKqdzaNDPidjFYN+brWAIAtEvBVA2ZM9ZQ6VOsOWV7GKN4rqCw25o6hKlABFxuk
	 vUTveY117yFZ/aowVV3LrFd2lgfyZPuj8MjCi8tb35FvAFXPOQyM9Sf2L3yqmBN5MjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930670;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0uFf8U7LvBHIAlgCiiZserMQQ6VHTLlf6iL6Y6YC7v4=;
	b=skKe1sAIZdOUCp8kev/qGMO8ks+MNkE2t+/pr5rtCtaGWKrNZRdE6C0ULAUF92avwJ4r
	 627Tl8QgXbtLVc/yh4jI3bA/uHMx6mY/wMF6GO9nU18cwK7fTHD/6W1UUIlKTNTm46ehP
	 Fw5JTvf3VanwlkAVwU3UBm05RlevkQnsKcyJNeHEuI6yOvKFCKchRW8QP4CqguLvwlQuY
	 S2pt/1pZpTnaZH8S5Tm8nS8bS24pGjRrvuksbt56pSw2W132WtE6/PnGP1BdG1uU2SXut
	 fqEEQtke25ldBFtBIzkeNFzMNKODGbI6yT+pR20Dr7IQn4T2EpiUTqliKGAO0ZtyqnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BxecIH6l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70855606A31A;
	Thu, 10 Dec 2026 19:24:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BxecIH6l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1745E1F0092B;
	Thu, 10 Dec 2026 19:24:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796930669;
	bh=0uFf8U7LvBHIAlgCiiZserMQQ6VHTLlf6iL6Y6YC7v4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BxecIH6ltmc73uSydYFzH9lKzHGu89qXPWyGk0Z0VIGLhOQ+zz95W6BVzNjHLfmAe
	 Rp+sih8xHzVQCjj+2zxEerj66y6qGVVY1wzT1WP8AZkkC4pzhJHXd2ceusgUwFRFiL
	 zcGiJK9c3BHcDPJlAFp2attzD3+E8X8n6CTW7z1dGZxGO5CagPrYw/jPAZuwc56cwQ
	 gcMVNcjJDNv22Gp+0tGWZbmfhFu/lJj+nZXVWejtxOiOLxVRSOuUiexWoambdpOLZX
	 2BXTA24v466pQo+0hKkXJLEv+HhDNHydDit/ZBalUTC/2MRWvOBVxhj9an3+8+75iz
	 rndIh4p/SwqPQ==
Date: Thu, 10 Dec 2026 19:24:27 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Saurabh Singh Sengar <ssengar@linux.microsoft.com>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	linux-crypto@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H . Peter Anvin" <hpa@zytor.com>,
	Luis Chamberlain <mcgrof@kernel.org>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Daniel Gomez <da.gomez@kernel.org>,
	Sami Tolvanen <samitolvanen@google.com>,
	Aaron Tomlin <atomlin@atomlin.com>, linux-modules@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Mark Rutland <mark.rutland@arm.com>, linux-kernel@vger.kernel.org,
	ssengar@microsoft.com, srivatsa@csail.mit.edu,
	jloeser@linux.microsoft.com
Subject: Re: [RFC PATCH] lib/crypto, lib/crc: Select optimized code before
 SMP bringup on x86
Message-ID: <20261210192427.GC1623288@google.com>
References: <20261210163806.1246348-2-ssengar@linux.microsoft.com>
 <20261210183100.GA1623288@google.com>
 <axrzOgmhllba6ahx@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
 <9e2aa4dc-0bfd-4491-94e9-45b8823352a6@app.fastmail.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9e2aa4dc-0bfd-4491-94e9-45b8823352a6@app.fastmail.com>

On Thu, Dec 10, 2026 at 07:55:42PM +0100, Ard Biesheuvel wrote:
> 
> 
> On Thu, 10 Dec 2026, at 19:45, Saurabh Singh Sengar wrote:
> > On Thu, Dec 10, 2026 at 06:31:00PM +0000, Eric Biggers wrote:
> >> On Thu, Dec 10, 2026 at 08:38:07AM -0800, Saurabh Sengar wrote:
> >> > The CRC and crypto library initcalls enable static keys and update
> >> > static calls according to the CPU features. As subsys_initcall()s they
> >> > run after the secondary CPUs are up, and on x86 each of these updates
> >> > does up to three broadcast IPIs to synchronize all CPUs.
> >> > 
> >> > On a 640 vCPU Hyper-V guest (AMD EPYC 9965) that is about 170
> >> > broadcasts, and the library initcalls take about 250ms in total:
> >> > 
> >> >   sha256_mod_init()        41ms
> >> >   sha1_mod_init()          37ms
> >> >   sha512_mod_init()        35ms
> >> >   crc32_mod_init()         24ms
> >> >   crc64_mod_init()         24ms
> >> >   aes_mod_init()           21ms
> >> >   chacha_mod_init()        18ms
> >> >   gf128hash_mod_init()     17ms
> >> >   crc_t10dif_mod_init()    12ms
> >> >   poly1305_mod_init()      12ms
> >> >   blake2s_mod_init()        9ms
> >> > 
> >> > On x86 the boot CPU's features are known once arch_cpu_finalize_init()
> >> > has run, and the alternatives are already applied based on them before
> >> > the secondary CPUs are started. So these initcalls can also run before
> >> > SMP bringup, when code patching only has to synchronize the boot CPU.
> >> > The x86 perf code already updates static calls from an early_initcall().
> >> > 
> >> > Add cpu_feature_initcall(), which is an early_initcall() if the
> >> > architecture selects ARCH_HAS_EARLY_CPU_FEATURES, and a
> >> > subsys_initcall() otherwise. So nothing changes for modules or for
> >> > other architectures. Select it on x86 and use it for the lib/crypto
> >> > and lib/crc initcalls that select optimized code. The ML-DSA initcall
> >> > only runs the FIPS self-test, so it stays a subsys_initcall(). The
> >> > libgf128hash initcall still runs before the libaes one, as libaes
> >> > expects.
> >> > 
> >> > With this change the library initcalls take less than 2ms, and all
> >> > initcalls are done 263ms earlier.
> >> > 
> >> > Signed-off-by: Saurabh Sengar <ssengar@linux.microsoft.com>
> >> > ---
> >> > On x86 this selects the code from the boot CPU's features, rather than
> >> > from the features common to all CPUs up at boot. I don't think that
> >> > matters: the alternatives are already applied from the boot CPU's
> >> > features, the secondary CPUs set XCR0 from them, and a CPU brought
> >> > online after these initcalls was never checked either. But please let
> >> > me know if CPUs with fewer features than the boot CPU are meant to be
> >> > supported.
> >> > 
> >> > My patch to batch the static call text pokes on x86 [1] gets all
> >> > initcalls done about 108ms earlier here on its own. With this patch
> >> > applied it makes no measurable difference on this guest (3435ms vs
> >> > 3440ms, mean of five boots each), though it may still help elsewhere.
> >> > 
> >> > [1] https://lore.kernel.org/r/20261209183846.1067377-2-ssengar@linux.microsoft.com
> >> 
> >> I agree with the premise of making these run earlier.  However, this
> >> patch overlooks that most the crypto and CRC code uses kernel-mode FPU
> >> sections, which need to be considered as well.
> >> 
> >> In most kernels the requirement is just that the code functions
> >> correctly: either irq_fpu_usable() needs to return false, or it needs to
> >> return true and kernel-mode FPU needs to work as expected.
> >> 
> >> However, the FIPS self-tests are in these initcalls too (for certain
> >> algorithms like aes, sha256, sha512).  For kernels booted with fips=1,
> >> kernel-mode FPU does need to be usable in the initcall, as the optimized
> >> code is supposed to be what is tested.
> >> 
> >> Anyway, I'll look at the details of this patch and whether there's any
> >> interaction with the FPU initialization code.  Just it seems this was
> >> not considered at all yet.
> >> 
> >> - Eric
> >
> >
> > Thanks, I should have covered this in the changelog.
> >
> > I boot tested an earlier version of this patch with fips=1 on the same
> > guest, and it came up without any warnings or panics. 
> >
> > Here's my undersatnding:
> > On x86, arch_cpu_finalize_init() calls fpu__init_system() and
> > fpu__init_cpu() from start_kernel(), and fpu__init_cpu() sets
> > kernel_fpu_allowed on the boot CPU. So kernel-mode FPU is already set
> > up before do_pre_smp_initcalls() runs.
> >
> 
> We should be using alternatives patching based on [synthetic] CPU features
> rather than static keys if we want the patching to occur earlier. When the
> algorithm gets registered is not the problem here, it's the static call
> updates, which are redundant in many cases.
> 
> E.g., cpu_feature_enabled(X86_FEATURE_FOO) will be patched before SMP init
> into the right instruction, and so it can be called directly from the glue
> code. No need to wrap it in a static key.
> 
> There may be more complex logic that we cannot express in the same manner
> today, but we could add synthetic CPU features for those.

For a single X86_FEATURE_* flag check that works great, but it is very
common for multiple flags to be checked together.  Just to give one
example, some of the CRC code is conditional on: PCLMULQDQ && VPCLMULQDQ
&& AVX2 && AVX512BW && AVX512VL && !PREFER_YMM.  The AES code checks
even more, as it has to check for AES-NI and VAES too.  There are also a
couple cases where the model number is checked.

So taken literally, as I understand it, this suggestion would result in
10+ new synthetic CPU features for various combinations, including ones
like
X86_CPU_FEATURE_AESNI_VAES_PCLMULQDQ_VPCLMULQDQ_AVX2_AVX512BW_AVX512VL_BMI2_ZMM.

We could simplify a bit by taking in to account what real CPUs actually
have (e.g., that one could maybe be "VAES_AVX512", and the CRC code
could check it even though it doesn't actually need the AES part).

But it seems it would get out of hand quickly.

Not sure if you had something else in mind.

- Eric
