Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798448473;
	b=b1heDRLtMxH5brq46ZA+MdUGmrdUt/GPMc5lZsRbBtUY8Hsf/NPuCLvL8M2R3ts4z2VW
	 5gLtHdStwIXbtpcxjMCB71XyPcV91nEZE6I/JDRx8jCq0LwzrKcC7qbpTt26MvpCidWA2
	 VUe+6IJvo3rUmoENxejoIWaLuJ/7RsvGvbUsu/bMsG3VUWucULj1wjvpyC3Zm2SQBakHz
	 /YoBG7yxO67/zR12RgjSAuvzSw4slGfGB2rHpYT2hCC5Uy90GVb82jBLMlGWtcEw+7/ee
	 t8ChaEen/KdMYoOKf7qQrEZWqXRDJjW2dhDLYyktszXuT9eKl72Z7H8tjAs9SJb3y+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798448473;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hfsdlPkFuHnij4yUzYVcT5odiNnwdYngldEAGD1wIeQ=;
	b=ItH7/BjsvzkTfjW666BbHaZBV98coTnjkFK9H7J+mCHyvqvVHyLtxlVppo+PJypj9kUq
	 K0fx+0gNGBwN1QqqQc+6fi3vkJJ/zon1od+MiOs3afKHY6RJBV+hpK/M/H86nuu9RZE8I
	 mwJfHQw3MEd94Yl6WfP7Q3YRkQJ8alOIYbjZTFMDn80jRXIIYGl4aG1wH5CTT8ONk+5Xk
	 SJtYTzxZotWlJYxvb36Y4sZvQwRau6gTT7mbW6vTd4zipIcN84A4c+4M3sY2LclEYhyRG
	 YKH4PEjamBcu3+cnz5/wGqVzPMHgCvgEMz00GbhxbipBpG1rvgTUryWNYyZa2cLgm8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LSRbyv5o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBD83606A683
	for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 09:01:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LSRbyv5o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBD331F000DB;
	Mon, 28 Dec 2026 09:01:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798448473;
	bh=hfsdlPkFuHnij4yUzYVcT5odiNnwdYngldEAGD1wIeQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LSRbyv5omoWIim129g/jRHGDKjqvOSdGEPou65fZWM2ryJrs90DIWS7ZBf2QLi/G7
	 ew3iydG/Aw96G8CvCuHsE7qz5QgJd/QI7+SGhYJPJoNkiUPiE8d8p68VaEv09fjjbN
	 g2rh05nQlYtkyMJ6fadMQ5qxsoUjwlyrWbkZynareogvWy6NbZPHGP9pku0bb14QOh
	 SXM3CqZ5MlVLo11MxspPoX/jHD4YJ0SWxh34Pt2wmCVLflqqvjCt7tYuyjnk1/jwPA
	 emDRBx3DRIoQg1I3Zny+tiEKl7zUYYXk586mpHaH90XKqhaed1fHvK/kNVaJIjCjp0
	 oevSKL3BpKwBQ==
Message-ID: <sashiko-outbox-290173@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 4/5] lib/crypto: riscv/sha3: Use Zbb for the
 Keccak-f permutation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhanpeng Zhang" <zhangzhanpeng.jasper@bytedance.com>, linux-crypto@vger.kernel.org, ebiggers@kernel.org, Jason@zx2c4.com, ardb@kernel.org
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, tytso@mit.edu, herbert@gondor.apana.org.au, yuanzhu@bytedance.com, cuiyunhui@bytedance.com, davem@davemloft.net
In-Reply-To: <20261228085016.2822-11-zhangzhanpeng.jasper@bytedance.com>
References: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>
 <20261228085016.2822-11-zhangzhanpeng.jasper@bytedance.com>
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
Date: Mon, 28 Dec 2026 09:01:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] lib/crypto: riscv/sha3: non-restrict rc aliases state in
  sha3_keccakf_zbb()
--

commit f80dc5f151aef932e063fab473d705e2b380be14
Author: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>

lib/crypto: riscv/sha3: Use Zbb for the Keccak-f permutation

This commit compiles a RISC-V Zbb variant of the Keccak-f permutation in
a separate object file and dispatches to it when both Zbb and Zkt are
available.

> diff --git a/lib/crypto/sha3.c b/lib/crypto/sha3.c
> index 286a2373c1562..c9b74622d3f16 100644
> --- a/lib/crypto/sha3.c
> +++ b/lib/crypto/sha3.c

[ ... ]

> @@ -152,11 +157,11 @@ static SHA3_INLINE void sha3_keccakf_one_round_gene=
ric(u64 st[25], int round)
>  	st[24] ^=3D bc[ 4];
> =20
>  	/* Iota */
> -	st[0] ^=3D sha3_keccakf_rndc[round];
> +	st[0] ^=3D rc;
>  }
> =20
>  /* Generic implementation of the Keccak-f[1600] permutation */
> -static void sha3_keccakf_generic(struct sha3_state *state)
> +static void sha3_permute(struct sha3_state *state, const u64 *rc)
>  {
>  	/*
>  	 * Temporarily convert the state words from little-endian to native-
> @@ -168,12 +173,23 @@ static void sha3_keccakf_generic(struct sha3_state =
*state)
>  		state->native_words[i] =3D le64_to_cpu(state->words[i]);
> =20
>  	for (int round =3D 0; round < SHA3_KECCAK_ROUNDS; round++)
> -		sha3_keccakf_one_round_generic(state->native_words, round);
> +		sha3_keccakf_one_round_generic(state->native_words, rc[round]);
> =20
>  	for (int i =3D 0; i < ARRAY_SIZE(state->words); i++)
>  		state->words[i] =3D cpu_to_le64(state->native_words[i]);
>  }
> =20
> +#ifdef RISCV_ZBB_VARIANT
> +void sha3_keccakf_zbb(struct sha3_state *state, const u64 *rc)
> +{
> +	sha3_permute(state, rc);
> +}

[Severity: Medium]
Can passing rc as a non-restrict pointer defeat register allocation in
sha3_keccakf_zbb()?

Because riscv/sha3-zbb.o is built separately with CC_FLAGS_LTO removed,
the compiler must assume rc can alias state->native_words.  In
sha3_permute(), that blocks keeping the 25 state words in registers
across the 24 rounds and prevents sinking the rc[round] load to Iota.

Qualifying state and rc with __restrict (or referencing sha3_keccakf_rndc
as an extern array) would let the compiler optimize across rounds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228085016.2822=
-7-zhangzhanpeng.jasper@bytedance.com?part=3D4
