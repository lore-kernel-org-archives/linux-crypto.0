Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928318;
	b=o8jbobt/QMj0KFTKLr89Ozn1M5mWQLMiqAjWLxHVM8TlUR1CIcPK1GvMeArEaRkWeffK
	 mZQVvkvienVoWskmF3R7DrypKOk2zOyVj2ZZL7scUgP6XSHiOZJ09xQF38KlfYQngkTHI
	 TtQwdQ7VkPfzLfUFfzIQw+SnqdPNZ2W1FMlYvJUPS3C46XjeDeg8ofc+rbQ5mOCc8MPCx
	 OdxYU4wYQASU3YTCRQ/V1OONJwoKcjP9G8TsiOR3+j+0bYu9t6RT+5S/DB8lZKw285SOL
	 2dpspfpJTV9T/Ep7F9o+MC6HVhH55XClzZpgdOLDg5CDR8NcS/v5DbDnusEsQoA9zyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928318;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=xALBSlPXN8mRvU5Q0aKYnHpVIy0JkXk0D/97eu0iuVc=;
	b=Q2Y3iNwM+DT4qSTZGI1rSHr1ezdXmgXh9fWDvNvln6ySM3PM3rygJqHg17L+hBaurdSG
	 95oH0vzjOSVxnUjlQp3PloKC0T3GmnnNi4pp7s1BL3upcCVNOhbQJHyEYd2qTOEGrU1+Q
	 s+MumCkGUgHCRAmUelJfIh9C3/6R/a0e9N7W1mdPPnmp9muAveIFfWRC84gQvbn7uA5Bn
	 VtH7goxJf7evsAJXvA4f2g9eppBchw7q4zDZcYfbuIdwm/YXgn9yonmpdlhnP0HEHEmCw
	 ScWiyF7DWuGhk954OMFo+QtliyTLwYnJgZka922k64gxkrRt0aq2N1XHiyU6dg9WO3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=f1ur5wIe;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7DE92606A325;
	Thu, 10 Dec 2026 18:45:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DE92606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=f1ur5wIe
Received: by linux.microsoft.com (Postfix, from userid 1127)
	id 66F5220B7167; Thu, 10 Dec 2026 10:45:14 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 66F5220B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796928314;
	bh=xALBSlPXN8mRvU5Q0aKYnHpVIy0JkXk0D/97eu0iuVc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=f1ur5wIee1ndFfCBqAlV5r8c5oAoBIhsNiVNc1RF9Pr3nk/PfhvnOldkTQaGdWiOJ
	 v8M1e0sRKn491FEviYuwLBQlBLZsJ/EDhWgyzv8oixJaQpNzoum/klhrMJw5rVo2Ua
	 LRG4SPY9WhJtbeqALxD229ByK1+wlY72MGlttJW8=
Date: Thu, 10 Dec 2026 10:45:14 -0800
From: Saurabh Singh Sengar <ssengar@linux.microsoft.com>
To: Eric Biggers <ebiggers@kernel.org>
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
Message-ID: <axrzOgmhllba6ahx@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <20261210163806.1246348-2-ssengar@linux.microsoft.com>
 <20261210183100.GA1623288@google.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="6BTIykc4tEDCjwNO"
Content-Disposition: inline
In-Reply-To: <20261210183100.GA1623288@google.com>


--6BTIykc4tEDCjwNO
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 06:31:00PM +0000, Eric Biggers wrote:
> On Thu, Dec 10, 2026 at 08:38:07AM -0800, Saurabh Sengar wrote:
> > The CRC and crypto library initcalls enable static keys and update
> > static calls according to the CPU features. As subsys_initcall()s they
> > run after the secondary CPUs are up, and on x86 each of these updates
> > does up to three broadcast IPIs to synchronize all CPUs.
> >=20
> > On a 640 vCPU Hyper-V guest (AMD EPYC 9965) that is about 170
> > broadcasts, and the library initcalls take about 250ms in total:
> >=20
> >   sha256_mod_init()        41ms
> >   sha1_mod_init()          37ms
> >   sha512_mod_init()        35ms
> >   crc32_mod_init()         24ms
> >   crc64_mod_init()         24ms
> >   aes_mod_init()           21ms
> >   chacha_mod_init()        18ms
> >   gf128hash_mod_init()     17ms
> >   crc_t10dif_mod_init()    12ms
> >   poly1305_mod_init()      12ms
> >   blake2s_mod_init()        9ms
> >=20
> > On x86 the boot CPU's features are known once arch_cpu_finalize_init()
> > has run, and the alternatives are already applied based on them before
> > the secondary CPUs are started. So these initcalls can also run before
> > SMP bringup, when code patching only has to synchronize the boot CPU.
> > The x86 perf code already updates static calls from an early_initcall().
> >=20
> > Add cpu_feature_initcall(), which is an early_initcall() if the
> > architecture selects ARCH_HAS_EARLY_CPU_FEATURES, and a
> > subsys_initcall() otherwise. So nothing changes for modules or for
> > other architectures. Select it on x86 and use it for the lib/crypto
> > and lib/crc initcalls that select optimized code. The ML-DSA initcall
> > only runs the FIPS self-test, so it stays a subsys_initcall(). The
> > libgf128hash initcall still runs before the libaes one, as libaes
> > expects.
> >=20
> > With this change the library initcalls take less than 2ms, and all
> > initcalls are done 263ms earlier.
> >=20
> > Signed-off-by: Saurabh Sengar <ssengar@linux.microsoft.com>
> > ---
> > On x86 this selects the code from the boot CPU's features, rather than
> > from the features common to all CPUs up at boot. I don't think that
> > matters: the alternatives are already applied from the boot CPU's
> > features, the secondary CPUs set XCR0 from them, and a CPU brought
> > online after these initcalls was never checked either. But please let
> > me know if CPUs with fewer features than the boot CPU are meant to be
> > supported.
> >=20
> > My patch to batch the static call text pokes on x86 [1] gets all
> > initcalls done about 108ms earlier here on its own. With this patch
> > applied it makes no measurable difference on this guest (3435ms vs
> > 3440ms, mean of five boots each), though it may still help elsewhere.
> >=20
> > [1] https://lore.kernel.org/r/20261209183846.1067377-2-ssengar@linux.mi=
crosoft.com
>=20
> I agree with the premise of making these run earlier.  However, this
> patch overlooks that most the crypto and CRC code uses kernel-mode FPU
> sections, which need to be considered as well.
>=20
> In most kernels the requirement is just that the code functions
> correctly: either irq_fpu_usable() needs to return false, or it needs to
> return true and kernel-mode FPU needs to work as expected.
>=20
> However, the FIPS self-tests are in these initcalls too (for certain
> algorithms like aes, sha256, sha512).  For kernels booted with fips=3D1,
> kernel-mode FPU does need to be usable in the initcall, as the optimized
> code is supposed to be what is tested.
>=20
> Anyway, I'll look at the details of this patch and whether there's any
> interaction with the FPU initialization code.  Just it seems this was
> not considered at all yet.
>=20
> - Eric


Thanks, I should have covered this in the changelog.

I boot tested an earlier version of this patch with fips=3D1 on the same
guest, and it came up without any warnings or panics.=20

Here's my undersatnding:
On x86, arch_cpu_finalize_init() calls fpu__init_system() and
fpu__init_cpu() from start_kernel(), and fpu__init_cpu() sets
kernel_fpu_allowed on the boot CPU. So kernel-mode FPU is already set
up before do_pre_smp_initcalls() runs.

Please let me know if you want me to run more tests.

- Saurabh

--6BTIykc4tEDCjwNO
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYIAB0WIQSOqWrMiH3/c1LKmklbHLbp+maJpgUCaxrzNQAKCRBbHLbp+maJ
pvpmAQDYbmk70GRXreW9jI+k2w5jyI5GNno7VU+YWkqJEgNwfgD/SzxTl/GF68u+
gAyIz6gsBhuGr1fAPq8J8cibJj2lQAo=
=p0x7
-----END PGP SIGNATURE-----

--6BTIykc4tEDCjwNO--
