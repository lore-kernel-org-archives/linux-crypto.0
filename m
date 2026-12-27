Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415149;
	b=HdXtOoIPsAaBYYvueVN8puhGVocCcMj2H9y7KUFx4EkEUTJLawXnY2/3UP8BVog2asf0
	 nffvMxIq1sQHYnAxX/Cd562pf42HitL5MzhqVErYfTQBLNAlnV+8nHBtV9pPz0aulBJGC
	 C5+HCB5JKJI8TS+iBuppKpozH9uEm1bdHDXXxA2njqZhldZI2mwUSamjmORIx+Dk37i7g
	 OLTLwEGNFkyw6ZnfIj97lQ4G+J0I7QCKppX4X5ABqNZ0M/cZ0oa01RieLp4KSxZWQrYwd
	 H/oZ8Lr/Nx5QVHKCJzlrpBEAx19xlcd1R/tke13zYLrvHT03y12FAty+Wj/wJnaiF3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415149;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dDnZOoPv+pggU0goGaMoTxIyx/tzC48j38EFcWHMKrA=;
	b=oDQ0Z0aTNx4I1bAV1BNe9o/caL3N8JfDcI8Fkk5XE98x3xjJBSIKr/O0caSF1rpM7uj2
	 1EGNyAqRDutvAO1mhYV/Nnj0loB+bcOX0A1NOTtiMY+k2+h7OiFlnr6mlCX0RoR6K3fGL
	 bg2qDI0Ndt+MWdXwWT28GX6KbsCXCnELaepl/DMawj5cvJ3jTEQIyLporX5RFxZmYNnhI
	 kllctUW8HYND/MgFXS6VY3fJaIC7of/PS1SWcF729Z/vMtu3zL264yfoGrbMrGxUytnLP
	 WvH+hvUyLDSnSwvGQv3d2u3yWP7kVVBp+/bbl/SinGXauNfUsqyxvzo02Tjr6uHA8yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SNCaais6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD2B0606A31F
	for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 23:45:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SNCaais6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C71A71F000D9;
	Sun, 27 Dec 2026 23:45:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798415149;
	bh=dDnZOoPv+pggU0goGaMoTxIyx/tzC48j38EFcWHMKrA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=SNCaais6xFgxG1Ki6x6OaqfE+VU8nmk8zYHXMoIHt8GGK8RZ8eLu2BRanJY711HO3
	 hESNawSRkkI3RsESjUGXPFdNKV6g4KhC5wd/HRXW2iT71f2lgnj2aMcDrfxmvgFFa1
	 JwNi50QR1j8E5D9/PSWidWskrpgjW2DG6sddGanI3mQMSFeLKDn8yso0sia6XQFwzz
	 0pR8l8kTSH7x6GsDwUFVnf3oCTcMS/+k+7q6nH4aUP3xpDAqFQ2JEx9LJfxHX9F5B9
	 eml9B0DaHauacKawuhBdID+OwoJa823hsoTaYZsuahidpDtsRe+GJSePa6oOtDIU2l
	 sugWmtgjYoMbA==
Message-ID: <sashiko-outbox-289886@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH crypto 2/3] crypto: x86 - process eight GHASH blocks at
 a time with PCLMUL and AVX
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jason A. Donenfeld" <Jason@zx2c4.com>, "Eric Biggers" <ebiggers@kernel.org>, "Ard
 Biesheuvel" <ardb@kernel.org>, linux-crypto@vger.kernel.org
In-Reply-To: <20261227233104.250660-3-Jason@zx2c4.com>
References: <20261227233104.250660-1-Jason@zx2c4.com>
 <20261227233104.250660-3-Jason@zx2c4.com>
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
Date: Sun, 27 Dec 2026 23:45:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] crypto: x86: mixed SSE and VEX instructions in
  ghash_blocks_pclmul_avx()
--

commit 62ab11c02e11b39635f8053a7860ad8c0faeb9e2
Author: Jason A. Donenfeld <Jason@zx2c4.com>

crypto: x86 - process eight GHASH blocks at a time with PCLMUL and AVX

This commit adds an 8-way AVX and PCLMUL GHASH path by sharing the POLYVAL
assembly code and byte-reversing each input block before XORing it with the
accumulator.

> diff --git a/lib/crypto/x86/polyval-pclmul-avx.S b/lib/crypto/x86/polyval=
-pclmul-avx.S
> index 7f739465ad35f..7c42eebf9187b 100644
> --- a/lib/crypto/x86/polyval-pclmul-avx.S
> +++ b/lib/crypto/x86/polyval-pclmul-avx.S

[ ... ]

> @@ -48,8 +49,21 @@
>  .Lgstar:
>  	.quad 0xc200000000000000, 0xc200000000000000
> =20
> +.section .rodata.cst16.bswap_mask, "aM", @progbits, 16
> +.align 16
> +.Lbswap_mask:
> +	.octa 0x000102030405060708090a0b0c0d0e0f
> +
>  .text
> =20
> +/* GHASH uses the same powers and accumulator in POLYVAL representation.=
 */
> +.macro load_msg offset
> +	movups \offset(MSG), %xmm0
> +	.if .Lghash
> +	vpshufb BSWAP, %xmm0, %xmm0
> +	.endif
> +.endm
> +
>  /*
>   * Performs schoolbook1_iteration on two lists of 128-bit polynomials of=
 length
>   * count pointed to by MSG and KEY_POWERS.
> @@ -85,14 +99,23 @@
>   * extra multiplication of SUM and h^8.
>   */
>  .macro schoolbook1_iteration i xor_sum
> -	movups (16*\i)(MSG), %xmm0
> +	load_msg (16*\i)
>  	.if (\i =3D=3D 0 && \xor_sum =3D=3D 1)
>  		pxor SUM, %xmm0
>  	.endif
> -	vpclmulqdq $0x01, (16*\i)(KEY_POWERS), %xmm0, %xmm2
> -	vpclmulqdq $0x00, (16*\i)(KEY_POWERS), %xmm0, %xmm1
> -	vpclmulqdq $0x10, (16*\i)(KEY_POWERS), %xmm0, %xmm3
> -	vpclmulqdq $0x11, (16*\i)(KEY_POWERS), %xmm0, %xmm4
> +	.if .Lghash
> +	movups (16*\i)(KEY_POWERS), %xmm5
> +	mul_add %xmm5
> +	.else
> +	mul_add (16*\i)(KEY_POWERS)
> +	.endif
> +.endm
> +
> +.macro mul_add key
> +	vpclmulqdq $0x01, \key, %xmm0, %xmm2
> +	vpclmulqdq $0x00, \key, %xmm0, %xmm1
> +	vpclmulqdq $0x10, \key, %xmm0, %xmm3
> +	vpclmulqdq $0x11, \key, %xmm0, %xmm4
>  	vpxor %xmm2, MI, MI
>  	vpxor %xmm1, LO, LO
>  	vpxor %xmm4, HI, HI

[Severity: Medium]
Does mixing legacy SSE moves with VEX instructions in
ghash_blocks_pclmul_avx() cause AVX-SSE transition stalls?

When userspace runs 256-bit AVX code (such as glibc memcpy) before entering
kernel GHASH, kernel_fpu_begin_mask() saves user XSTATE via os_xsave()
without executing vzeroupper, leaving the upper 128-bit YMM lanes dirty.

Here load_msg pairs legacy movups with vpshufb, schoolbook1_iteration adds
movups into %xmm5 before vpclmulqdq, and hash_blocks loads BSWAP with movaps
after vmovdqa (alongside existing pxor, pshufd, and pclmulqdq).  Since %xmm5
and BSWAP are never written by VEX, their upper YMM halves stay dirty.

Unlike the pure-SSE ghash_blocks_pclmul() this replaces, alternating SSE and
VEX with dirty upper YMM state causes four ~70-cycle stalls per 16-byte blo=
ck
on Intel Sandy Bridge through Broadwell, and adds YMM5 false dependencies
plus FP-to-integer domain crossing overhead on Skylake and newer CPUs.

Using VEX-128 integer instructions throughout polyval-pclmul-avx.S (vmovdqu,
vmovdqa, vpxor, vpshufd, vpclmulqdq) would avoid these stalls and match the
other AVX assembly in lib/crypto/x86/.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227233104.2506=
60-1-Jason@zx2c4.com?part=3D2
