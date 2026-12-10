Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927463;
	b=UfvZzzhaw8UrWG7l42In2ctQ0xH9LZe2zImVrXY2HC+PxUec/S+tvspIZV58U6KnKTnL
	 fhy+uZW511LG/CzomMJWSK3vpExYiXUaX/D+DbUBzO29ATSlSaPt+l5HEvNoYQo1GQ52O
	 p2/x4OCqUrBO+EIjcVeJ4iqDkOgo5aEwUdw4YCIwm1s6obeB5ZfNgLCoHZIHq3LJA5DW7
	 BHdOYZMb9HvRI9HEjFwSqxakfkhi1zlrxG+RlUSNdlkKOVyqfk9QylXCVy6ZoBFjyrP+3
	 97NC0bkTG1B5lFcRGjDwMjEqN5fwVP9LWEvLTI3kL9blTjIgh5tDWvJRW8RArLOkUxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927463;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7a9sz/5ale65XdZwtbTJoC9dThzpeTXDk84Wt2Le0js=;
	b=ioIkNkk+r5cX5cruwf0rY3Nc6JAEQDWWbuCgaP8NALcmAU5jvt9huhPW7Zc5YVjga58h
	 rBsJVMLWK6UQIKJ3TegYChdxFI6PCQRO+10vNjlkK+1cbJP+w9WHBnPQ9Rk9P/nzqEQaF
	 7hY1BHEcqv+im7RDo1MN9BO+as0WgO9X+p0KsVO7sgR81VRHUdHGWhA983TINOV/RggzN
	 p/TTOI01rIG77M7udREhHwF9OUmBgpYAxV8kFgvEbQ9hRkzZiOOHC/uYCkkJO5RN4vyxw
	 OuWxNSAoCJVwT9OOgANg+kI0kcdt3C0WdIssKZq9vzKMS0r7fslpeFjGyHDKfBMi43Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INpFehqu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CD4C606A31A;
	Thu, 10 Dec 2026 18:31:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INpFehqu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 611011F0092B;
	Thu, 10 Dec 2026 18:31:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927463;
	bh=7a9sz/5ale65XdZwtbTJoC9dThzpeTXDk84Wt2Le0js=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=INpFehquUN2W7CFZwKTM/P7ydyEysPoVsHiOPa6ZVdwYrtXjC46Q4Bdh6IoJdMiPu
	 uthnEWucWs1vDntn/ERKsKmXFv/4u6oH9/HsRq27F68GlbAH7dswt0xlYTCvcyYSRC
	 eDF00vzjSupIu1APXE3UxdtAzPk0WLRFQja25L5vvnOU2Y23N0Ba2Nk7oyc1foEcYm
	 4iD2eulsyUZy7AkCakUtOYM18ATdey9mxfnto4prhTKzYGLwMvZvannnYh9fIHTWeO
	 OXbKswrGKqe55DXjsRdxOIR/TEYEsyFfx1peGeC3sMNI9OlrcxCJVZ4VdxEv9JXefi
	 QWDjH/Ch9S7DQ==
Date: Thu, 10 Dec 2026 18:31:00 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: Saurabh Sengar <ssengar@linux.microsoft.com>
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
Message-ID: <20261210183100.GA1623288@google.com>
References: <20261210163806.1246348-2-ssengar@linux.microsoft.com>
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
In-Reply-To: <20261210163806.1246348-2-ssengar@linux.microsoft.com>

On Thu, Dec 10, 2026 at 08:38:07AM -0800, Saurabh Sengar wrote:
> The CRC and crypto library initcalls enable static keys and update
> static calls according to the CPU features. As subsys_initcall()s they
> run after the secondary CPUs are up, and on x86 each of these updates
> does up to three broadcast IPIs to synchronize all CPUs.
> 
> On a 640 vCPU Hyper-V guest (AMD EPYC 9965) that is about 170
> broadcasts, and the library initcalls take about 250ms in total:
> 
>   sha256_mod_init()        41ms
>   sha1_mod_init()          37ms
>   sha512_mod_init()        35ms
>   crc32_mod_init()         24ms
>   crc64_mod_init()         24ms
>   aes_mod_init()           21ms
>   chacha_mod_init()        18ms
>   gf128hash_mod_init()     17ms
>   crc_t10dif_mod_init()    12ms
>   poly1305_mod_init()      12ms
>   blake2s_mod_init()        9ms
> 
> On x86 the boot CPU's features are known once arch_cpu_finalize_init()
> has run, and the alternatives are already applied based on them before
> the secondary CPUs are started. So these initcalls can also run before
> SMP bringup, when code patching only has to synchronize the boot CPU.
> The x86 perf code already updates static calls from an early_initcall().
> 
> Add cpu_feature_initcall(), which is an early_initcall() if the
> architecture selects ARCH_HAS_EARLY_CPU_FEATURES, and a
> subsys_initcall() otherwise. So nothing changes for modules or for
> other architectures. Select it on x86 and use it for the lib/crypto
> and lib/crc initcalls that select optimized code. The ML-DSA initcall
> only runs the FIPS self-test, so it stays a subsys_initcall(). The
> libgf128hash initcall still runs before the libaes one, as libaes
> expects.
> 
> With this change the library initcalls take less than 2ms, and all
> initcalls are done 263ms earlier.
> 
> Signed-off-by: Saurabh Sengar <ssengar@linux.microsoft.com>
> ---
> On x86 this selects the code from the boot CPU's features, rather than
> from the features common to all CPUs up at boot. I don't think that
> matters: the alternatives are already applied from the boot CPU's
> features, the secondary CPUs set XCR0 from them, and a CPU brought
> online after these initcalls was never checked either. But please let
> me know if CPUs with fewer features than the boot CPU are meant to be
> supported.
> 
> My patch to batch the static call text pokes on x86 [1] gets all
> initcalls done about 108ms earlier here on its own. With this patch
> applied it makes no measurable difference on this guest (3435ms vs
> 3440ms, mean of five boots each), though it may still help elsewhere.
> 
> [1] https://lore.kernel.org/r/20261209183846.1067377-2-ssengar@linux.microsoft.com

I agree with the premise of making these run earlier.  However, this
patch overlooks that most the crypto and CRC code uses kernel-mode FPU
sections, which need to be considered as well.

In most kernels the requirement is just that the code functions
correctly: either irq_fpu_usable() needs to return false, or it needs to
return true and kernel-mode FPU needs to work as expected.

However, the FIPS self-tests are in these initcalls too (for certain
algorithms like aes, sha256, sha512).  For kernels booted with fips=1,
kernel-mode FPU does need to be usable in the initcall, as the optimized
code is supposed to be what is tested.

Anyway, I'll look at the details of this patch and whether there's any
interaction with the FPU initialization code.  Just it seems this was
not considered at all yet.

- Eric
