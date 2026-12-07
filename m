Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671035;
	b=2yuFBJXR8dclVt/uJhxoC0+8QHNAdooWBpizSBydWzGx+y9hBqrAZ/6eytggxCMakGP1
	 wUx9qz6rBiH7ajp26URKjit+/TPYpJ3iEbwjG0pP6iRi4/rECfS8yDk5E3kDNbFnBKnlL
	 1toJErmzY27f6428NEV5FogqXcaDtihgEykH/v8B6QsVvbi1lkilNDnTWIXKS3800r0k6
	 vxLR3+3tIJp0fGY/jM4CdvnadpFWJ6qdrYrna3RCXwias4PTsVo/REP/tszlyn/Da7MpM
	 6MOSo4iIAB03qDpar5X2K3V03bSGPY3isE0I+6l4mFlbAbFosSAiodSZCnyapi6WzZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671035;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=GyBAOBcS1ZO8uG3RlH+rqTX7rqLkkzPUA1Rsuk1FGfk=;
	b=ma3+ety1TIx0rohSJ9sKeanoHfrywukR7+etE5+8QJtDyzwtfCW6dAm42P0zygBxXrnt
	 nZd1zOFvx3RA085aI8ezcAr+D1WT0gZ/2cHPhMkjE34iSOZhLbW4dMBCvR+UoL5bSHvfE
	 h+my9XiXi8VExHsWZ3H01s4gZ60t2sMyGu4QQsrqRMz+jojCOP+uTJYcBp7FURlxTuMJ+
	 VEBR+lPFVSbXUFvACT+fbwFNktLABkC2grOODemDnLZAswkYQL0ytRSwnpzRmGpNkS9Pe
	 W7oT8HMSg762k3s/fsitHNEsVbGHYThcugzJjaSfxsl648c8ya7jGAygcjVAk8by+LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AXwXYIQv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D809606A31D
	for <linux-crypto@vger.kernel.org>; Mon,  7 Dec 2026 19:17:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AXwXYIQv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3A9F1F00936;
	Mon,  7 Dec 2026 19:17:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671035;
	bh=GyBAOBcS1ZO8uG3RlH+rqTX7rqLkkzPUA1Rsuk1FGfk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AXwXYIQvBs6NraZXD/MOj0+0oJRFzNvo3H7hSPyv8NMfRlphazyir4b4Voi7A+rt7
	 NFQCiGNPQ9vkNaeY8yIfdBvOFHCRJe8PXSwxKdWFxGNu5gQQv56N4utOLUu9bqAPEu
	 g1ZMlHEmdo3oYiKcWL/oWFwVCShm4e6J/3Qr8iNmUpUHm7W+9I5E7LzYJ20oyuZDaX
	 kVVtb0mjCrnWkf1metkNCfMpI+JFlFs6iEQ56kbvFkBsFIRTitrrRt2ukVWrAFYBLp
	 SWAe5rVhIU//gUk1SYjRy0y5Cf7D+MqqYtAqq0Te0xWvoWRUXgW3rcU302k+b2tUv2
	 DEnuKxU1OiTwQ==
Message-ID: <sashiko-outbox-254854@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] lib/crypto: Add an Adiantum library
Reply-To: sashiko-reviews@lists.linux.dev
To: "Laveesh Bansal" <laveeshb@laveeshbansal.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "Eric
 Biggers" <ebiggers@kernel.org>
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>, "Ard Biesheuvel" <ardb@kernel.org>, "David
 S. Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org
In-Reply-To: <20261207180601.58663-2-laveeshb@laveeshbansal.com>
References: <20261207180601.58663-1-laveeshb@laveeshbansal.com>
 <20261207180601.58663-2-laveeshb@laveeshbansal.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:17:14 +0000
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] lib/crypto: adiantum x86_64 ChaCha path lacks
  irq_fpu_usable() check
--

commit 6388ab0a21399b0ce9470473c92bfe0493a88729
Author: Laveesh Bansal <laveeshb@laveeshbansal.com>

lib/crypto: Add an Adiantum library

This commit moves the Adiantum implementation into a new library in
lib/crypto operating on contiguous buffers and converts crypto/adiantum.c
into a skcipher wrapper around it.

> diff --git a/include/crypto/adiantum.h b/include/crypto/adiantum.h
> new file mode 100644
> index 0000000000000..e3816173cc319
> --- /dev/null
> +++ b/include/crypto/adiantum.h
> @@ -0,0 +1,107 @@

[ ... ]

> +/**
> + * adiantum_preparekey() - Prepare a key for Adiantum encryption and dec=
ryption
> + * @key: (output) The key structure to initialize
> + * @raw_key: The raw key, of length ADIANTUM_KEY_SIZE
> + * @nrounds: The number of XChaCha rounds to use: 12 or 20. Adiantum as
> + *	     specified uses 12.
> + *
> + * Users should use adiantum_zeroize_key() to zeroize the key struct at =
the end
> + * of its lifetime.
> + *
> + * Context: Any context.
> + */
> +void adiantum_preparekey(struct adiantum_key *key,
> +			 const u8 raw_key[at_least ADIANTUM_KEY_SIZE],
> +			 int nrounds);

[Severity: Medium]
Are adiantum_preparekey(), adiantum_encrypt(), and adiantum_decrypt()
actually safe to call from any context on x86_64?

adiantum_preparekey() unconditionally calls xchacha_init() -> hchacha_block=
()
and chacha_crypt(), and adiantum_encrypt() and adiantum_decrypt() do the sa=
me
when len > 16.  In lib/crypto/x86/chacha.h, both hchacha_block_arch() and
chacha_crypt_arch() call kernel_fpu_begin() without checking irq_fpu_usable=
().

If a caller invokes one of these functions from a hardirq that interrupted =
an
active kernel FPU section, kernel_fpu_begin_mask() triggers
WARN_ON_FPU(!irq_fpu_usable()) and clobbers the interrupted context's live =
FPU
registers.

Either lib/crypto/x86/chacha.h should check irq_fpu_usable() and fall back =
to
the generic path, or include/crypto/adiantum.h should not document
"Context: Any context.".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207180601.5866=
3-1-laveeshb@laveeshbansal.com?part=3D1
