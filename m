Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935113;
	b=SGHJzR5/co0Hy+wyrbdc1/ofGfKoj0ko9xmWMIBIQWN8QvS10a4Pr949KqukKi3A/4so
	 vjwWJxOqecpZciH4BCKIUTNkdHTABkQXDDKsFyucLC+qNphdfIMv05sOrFo3xvNBnwlS4
	 CQqiIBBixButMk+v/hSRubvNE1bg/FKXkPYRdPgRbO1/oYflxeazqLfWoNGU9cv+w+a5g
	 Ihuv2qbDndYzVWUvrdaNRoSpM7BYBUzBjU7db2RGtRSH1N7cXjuCOeOANNMFZhOS+LSlq
	 bAKuCcRvKnCpDvRnIeAXwxW/2EiCho85ZhzaNGeIa9a9CYMU1/bEgKn7uzCMAS6Ka0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935113;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=R/+2DUZyV39utBIq8qlKcoXxifDkBE/b9hQXoYf2brg=;
	b=4GuhrRR3mgmVuP2VFR3Wvo8bWZlpchelY13HJjgd4FSh0SinLqUaan9J4HRFN4yFmw+Q
	 7mclVSSWjyfcsZ9pHqeZ1ueuR5QI2xinBaH4sQjqePbzzdE9i2pzDAZUDwbdsvVtmMU0l
	 ZmKEd3/OTVLqtvkIR+LXR4kiFLNQ4oFNZYeCFJwrPeL9/lJmTcBvG8S1CKWAhbdpiLLLR
	 KXzP8tyg16mSViyQ/UHmwcPiKi4gRIoP6awoFzSM/ABidY2Tohcfk9sg7t/OLmwWXLcyj
	 S3ae3DAdn6NYj9T+04VUuQbA/uirN2jJdV7bFVZniRffGrKtj+W6Zpd85SMaw/qjF1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BnSfNi/6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F98606A31A;
	Thu, 10 Dec 2026 20:38:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BnSfNi/6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 808A41F00936;
	Thu, 10 Dec 2026 20:38:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935113;
	bh=R/+2DUZyV39utBIq8qlKcoXxifDkBE/b9hQXoYf2brg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BnSfNi/6b6P2AeuModfDWB1dz92N0zHUTzPaqFm8OKLNlwOwDTBTAvknOgxYxO0VM
	 sdnMF2CPxGLDBUPcWmMWYHxqeGOCZdG6Pp/4V5Fa9ex9Zl07ZFC1lRQ66BIRAm81AN
	 eekzYloQDsHRr/ZdypW40hUsYWTl6Tj6CoTlwGa/GpdiBJin265A3xs+CAxRYelcLC
	 +Ys/yrMcrpN0Mv1lnZKL+doch7b0wOng4LSGItw5kyYT+AbtlnbabQontCNNQHdakE
	 shUs0HfwsyfGYrzz5OfEaWtKn7u2ECGE5oASg0iLPXotVQBK99in3QCTOrdMh682yT
	 Zs3WRfsIWa/ww==
Date: Thu, 10 Dec 2026 20:38:31 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: Saurabh Singh Sengar <ssengar@linux.microsoft.com>
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	linux-crypto@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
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
Message-ID: <20261210203831.GA1957487@google.com>
References: <20261210163806.1246348-2-ssengar@linux.microsoft.com>
 <20261210183100.GA1623288@google.com>
 <axrzOgmhllba6ahx@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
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
In-Reply-To: <axrzOgmhllba6ahx@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>

On Thu, Dec 10, 2026 at 10:45:14AM -0800, Saurabh Singh Sengar wrote:
> On Thu, Dec 10, 2026 at 06:31:00PM +0000, Eric Biggers wrote:
> > On Thu, Dec 10, 2026 at 08:38:07AM -0800, Saurabh Sengar wrote:
> > > The CRC and crypto library initcalls enable static keys and update
> > > static calls according to the CPU features. As subsys_initcall()s they
> > > run after the secondary CPUs are up, and on x86 each of these updates
> > > does up to three broadcast IPIs to synchronize all CPUs.
> > > 
> > > On a 640 vCPU Hyper-V guest (AMD EPYC 9965) that is about 170
> > > broadcasts, and the library initcalls take about 250ms in total:
> > > 
> > >   sha256_mod_init()        41ms
> > >   sha1_mod_init()          37ms
> > >   sha512_mod_init()        35ms
> > >   crc32_mod_init()         24ms
> > >   crc64_mod_init()         24ms
> > >   aes_mod_init()           21ms
> > >   chacha_mod_init()        18ms
> > >   gf128hash_mod_init()     17ms
> > >   crc_t10dif_mod_init()    12ms
> > >   poly1305_mod_init()      12ms
> > >   blake2s_mod_init()        9ms
> > > 
> > > On x86 the boot CPU's features are known once arch_cpu_finalize_init()
> > > has run, and the alternatives are already applied based on them before
> > > the secondary CPUs are started. So these initcalls can also run before
> > > SMP bringup, when code patching only has to synchronize the boot CPU.
> > > The x86 perf code already updates static calls from an early_initcall().
> > > 
> > > Add cpu_feature_initcall(), which is an early_initcall() if the
> > > architecture selects ARCH_HAS_EARLY_CPU_FEATURES, and a
> > > subsys_initcall() otherwise. So nothing changes for modules or for
> > > other architectures. Select it on x86 and use it for the lib/crypto
> > > and lib/crc initcalls that select optimized code. The ML-DSA initcall
> > > only runs the FIPS self-test, so it stays a subsys_initcall(). The
> > > libgf128hash initcall still runs before the libaes one, as libaes
> > > expects.
> > > 
> > > With this change the library initcalls take less than 2ms, and all
> > > initcalls are done 263ms earlier.
> > > 
> > > Signed-off-by: Saurabh Sengar <ssengar@linux.microsoft.com>
> > > ---
> > > On x86 this selects the code from the boot CPU's features, rather than
> > > from the features common to all CPUs up at boot. I don't think that
> > > matters: the alternatives are already applied from the boot CPU's
> > > features, the secondary CPUs set XCR0 from them, and a CPU brought
> > > online after these initcalls was never checked either. But please let
> > > me know if CPUs with fewer features than the boot CPU are meant to be
> > > supported.
> > > 
> > > My patch to batch the static call text pokes on x86 [1] gets all
> > > initcalls done about 108ms earlier here on its own. With this patch
> > > applied it makes no measurable difference on this guest (3435ms vs
> > > 3440ms, mean of five boots each), though it may still help elsewhere.
> > > 
> > > [1] https://lore.kernel.org/r/20261209183846.1067377-2-ssengar@linux.microsoft.com
> > 
> > I agree with the premise of making these run earlier.  However, this
> > patch overlooks that most the crypto and CRC code uses kernel-mode FPU
> > sections, which need to be considered as well.
> > 
> > In most kernels the requirement is just that the code functions
> > correctly: either irq_fpu_usable() needs to return false, or it needs to
> > return true and kernel-mode FPU needs to work as expected.
> > 
> > However, the FIPS self-tests are in these initcalls too (for certain
> > algorithms like aes, sha256, sha512).  For kernels booted with fips=1,
> > kernel-mode FPU does need to be usable in the initcall, as the optimized
> > code is supposed to be what is tested.
> > 
> > Anyway, I'll look at the details of this patch and whether there's any
> > interaction with the FPU initialization code.  Just it seems this was
> > not considered at all yet.
> > 
> > - Eric
> 
> 
> Thanks, I should have covered this in the changelog.
> 
> I boot tested an earlier version of this patch with fips=1 on the same
> guest, and it came up without any warnings or panics. 
> 
> Here's my undersatnding:
> On x86, arch_cpu_finalize_init() calls fpu__init_system() and
> fpu__init_cpu() from start_kernel(), and fpu__init_cpu() sets
> kernel_fpu_allowed on the boot CPU. So kernel-mode FPU is already set
> up before do_pre_smp_initcalls() runs.
> 
> Please let me know if you want me to run more tests.

It should be safe, but the help text for ARCH_HAS_EARLY_CPU_FEATURES
should clearly document the preconditions for selecting it.  Currently
it only mentions the CPU features.  It should also mention:

  1. Kernel-mode FPU/SIMD must already be initialized and usable on the
     boot CPU before early_initcall()s run.

  2. Secondary CPUs must safely report kernel-mode FPU/SIMD as unusable
     until their FPU/SIMD unit is initialized during SMP bringup.

- Eric
