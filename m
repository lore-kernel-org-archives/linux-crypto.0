Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798448551;
	b=mUc/WgSxy68wiwKzrMYN0X2WKvTm6rrxUhwvR2QVuxm9Ae9RK/rgpPrGwRslPAP4JG1I
	 /EqJFkbO2XMHIZM3XJSnC7xnYOKM6tjujJnxIicC8+bLwvK5xKHIh2Sb9+Fx8bxZvRfNh
	 J3IA7xEi7VmFK8KsFSj2EnY1zm2My5l2avQreahTtV6kApzNpJWyFCNWkl1RXCekkL7aa
	 IOItXN+ojlwx8XGonpnEVfu9pSZZHT6c4HUsuDQ1EPjvvI571mVtUcYHANfK7HgVHBFiV
	 FBJtSvK0ppwFM0vOStcO/9xR2BIrlCgjJSpCM3lNVeBhdiAH4cy91ZH5epctlZUwkgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798448551;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OznfA4afD797MII8IpCz6+xbZSA7FR7lTFPdfcRwmNQ=;
	b=SsveT2CJV0v4LoOt+v+rFLA2jmsyMt6nPg0qF7QHXVm7d2P7jlOK5IMLhQGpYilUVLsR
	 80MEOkoN13Dw+iXlu9pHcb6oGE8wdXEak6wItjV2vjCpAS0efyvTD842R145OfoS5KbMS
	 vY1VQMa8rhmSax8i7gcwBromRnXxKeH9AJ8y7Zfg0dr/vKrR12YlcV6FMHUZNRQP0oE84
	 I8mvE1xyS1v/w4Jq9KAU/O4Co5PKqXqQ1Is9EGuZyfVrTkR0tv9y587Z95SNrMQ/L22EZ
	 6iJWfVxNE1phJ1D5880ZCFaJy6lvbhhbb0t29/FKqs3mnoNR90aFFOGnJD+DDklW3mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2LT0E0M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB53606A31F
	for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 09:02:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2LT0E0M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4E231F000DA;
	Mon, 28 Dec 2026 09:02:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798448551;
	bh=OznfA4afD797MII8IpCz6+xbZSA7FR7lTFPdfcRwmNQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i2LT0E0MwxjMDfQDGObnkT5Pr24XITDnU9g4rm9OzK4Ev9oJaYTu/H7ver4XWsLQF
	 2f93iRrhJmb17RoNj9xYzo10qHOrF0jMksBA/dWxnS6KlHam9xqAnbREYk+ddQFEnv
	 lYIFmh3rDbJ75aPuMtIJ8zduvo6fiErBIKxjSvv69DJhbu1FH+sK8S1j9kpVpip2xX
	 4YmpSX04KFRMrsasDitY8aUUqBdvNfxFPnZs9BtBwnbQrz53SA1VBeYzR1uM3oJucZ
	 9egZoFjTb1xD+wuK7Od0KwKf0IA2cyB95MaUXq/+U7ajBy/6jlEI8oLaFM/GV/OALa
	 0YsaBu2Vb+waw==
Message-ID: <sashiko-outbox-290176@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 3/5] lib/crypto: riscv/gf128hash: Use clmul for
 GHASH and POLYVAL
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhanpeng Zhang" <zhangzhanpeng.jasper@bytedance.com>, linux-crypto@vger.kernel.org, ebiggers@kernel.org, Jason@zx2c4.com, ardb@kernel.org
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, tytso@mit.edu, herbert@gondor.apana.org.au, yuanzhu@bytedance.com, cuiyunhui@bytedance.com, davem@davemloft.net
In-Reply-To: <20261228085016.2822-10-zhangzhanpeng.jasper@bytedance.com>
References: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>
 <20261228085016.2822-10-zhangzhanpeng.jasper@bytedance.com>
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
Date: Mon, 28 Dec 2026 09:02:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] lib/crypto: riscv: non-volatile clmul asm in riscv_clmul64()
  may be hoisted
--

commit 8774dc93449d87d80a8f50734dda7f986255331a
Author: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>

lib/crypto: riscv/gf128hash: Use clmul for GHASH and POLYVAL

This commit adds a RISC-V scalar clmul/clmulh implementation for GHASH
and POLYVAL under CONFIG_RISCV_ISA_ZBC and factors the existing RISC-V
vector crypto Kconfig dependencies into CRYPTO_LIB_RISCV_VECTOR.

> diff --git a/lib/crypto/riscv/gf128hash.h b/lib/crypto/riscv/gf128hash.h
> index 4301a0384f609..6a03171df22b0 100644
> --- a/lib/crypto/riscv/gf128hash.h
> +++ b/lib/crypto/riscv/gf128hash.h
> @@ -1,12 +1,48 @@

[ ... ]

> +static __always_inline void riscv_clmul64(u64 a, u64 b, u64 *lo, u64 *hi)
> +{
> +	/* The first result must not clobber either input to clmulh. */
> +	asm (".option push\n\t"
> +	     ".option arch, +zbc\n\t"
> +	     "clmul %0, %2, %3\n\t"
> +	     "clmulh %1, %2, %3\n\t"
> +	     ".option pop"
> +	     : "=3D&r" (*lo), "=3Dr" (*hi) : "r" (a), "r" (b));
> +}
> +
> +#define polyval_blocks_arch polyval_blocks_arch
> +static void polyval_blocks_arch(struct polyval_elem *acc,
> +				const struct polyval_key *key,
> +				const u8 *data, size_t nblocks)
> +{
> +	if (!static_branch_likely(&have_clmul)) {
> +		polyval_blocks_generic(acc, &key->h, data, nblocks);
> +		return;
> +	}
> +
> +	do {
> +		acc->lo ^=3D get_unaligned((__le64 *)data);
> +		acc->hi ^=3D get_unaligned((__le64 *)(data + 8));
> +		polyval_mul_core(acc, &key->h, riscv_clmul64);
> +		data +=3D POLYVAL_BLOCK_SIZE;
> +	} while (--nblocks);
> +}

[Severity: Medium]
Can the compiler hoist the clmul/clmulh inline asm in riscv_clmul64()
above the have_clmul check?

Without the volatile qualifier, the compiler models the asm block as pure
and non-trapping.  Because riscv_clmul64() is always inlined right after
static_branch_likely(&have_clmul) in polyval_blocks_arch() and
ghash_blocks_arch(), the compiler is free to hoist clmul/clmulh above it.

This is especially easy when polyval_mul() or ghash_mul() inlines the call
with nblocks =3D=3D 1 and constant zeroes, making all inputs available befo=
re
the branch.  On an RV64 CPU without Zbc/Zbkc, executing a hoisted clmul
instruction triggers an illegal instruction trap.

Using asm volatile(...) in riscv_clmul64(), matching other runtime-gated
optional ISA instructions in arch/riscv/include/asm/bitops.h, prevents
code motion across the feature check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228085016.2822=
-7-zhangzhanpeng.jasper@bytedance.com?part=3D3
