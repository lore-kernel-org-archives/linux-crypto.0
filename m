Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798414762;
	b=LRl2I0IE3uRLYIhDt85TZ+Iri7Na25/uAqMgBylQ39nZFcj1ja1w4unPUvZOXtjXSoEv
	 MnIL2UJ1iqY/PIg6EN87YiDmsAjo3q7rQALz2NTFgicAe5eoyx1fxr6Z4UJmFzQ7apyTh
	 QBmtgZgZqRuihS8piLX2ubL2Hf2YJVOsqQPVV+NKazdHox+gkTdF6rmlAlBR669GsRUCp
	 hr5Uvzbt/8IFdZHV4z/BOrvH4JrvZN1vCf0YIkZ+eJgptx3y8jEJyW3mMr03ZJj4ooIu5
	 a72P1/eyLZZiMLMCb4sgVrDit55qTV9mi/JTL3NSR86GP+249jYmQmm+u4iYHO9fSDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798414762;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YcpYcJVXm2cHG4mzQ4vSUh4i7ZtVo6mgf5fBSnKF1xc=;
	b=PtrFsWRQpP+xGuiG/OIDcbUQ4pFAq2hDJMYSbE6Qh7nwKG4ghf3bNKCSC3HSEwsn+s8Z
	 a3PTsyrkK+dc8RPmNzU713DEVV4xM9QwcIbinSjASPsECV6mi5EuhfJRWh030C2euAtpn
	 5huID21HIu1i1kDfnkXwx4hgol3Jwsum7iiTj3zJOVJoslEMEMKjPhC0MlBvatILK9+4s
	 8vv74XO/0+8mjIeJgAXA5llRTfbm8VvnHitWERjR1xsG7UC6eW6Xk6BY7ZaSmcuyy7DR0
	 0GvXZzS6IyfYQKEI/9TH3CJUEZ0pgFLJBiiNHXGIgOkTn1MH/k5o411ppDdUNleMfjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eIbUhae6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A4A2606A31F
	for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 23:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eIbUhae6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C9531F000DA;
	Sun, 27 Dec 2026 23:39:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798414761;
	bh=YcpYcJVXm2cHG4mzQ4vSUh4i7ZtVo6mgf5fBSnKF1xc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=eIbUhae67iGq/tECAqP7j2yiceGsPAk/nt2nmpIi3bzIloC/XE4FJ5iA7nDafAuw9
	 g3pfCkRrjNR5VBqYu9WETT8LDmXgNt3OZveg7vgCwal2d1kEW/InZ/wZamBPacz/2T
	 OP52ZozdohgpdjuA14wv/2C/iCjQWv/E0hpwnlaZprVfDUH+rERHqwlEUhU6s6joWB
	 fZiFEw+M+HdCjFTTmwFZT5XDTnuf+nmgYM1TfxM0oGFPZpHh5+6QZ6F6uWEzM5/Ex+
	 AwOW7tYGZBGYCyXZ6mS5A0T10yNyuzLMK8mz9pkTTxOSycJ3t1a3UxfONB7nckh5+G
	 I5LBEGrxdJLHw==
Message-ID: <sashiko-outbox-289879@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH crypto 3/3] crypto: x86 - fold GHASH and POLYVAL tails
 into the last reduction
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jason A. Donenfeld" <Jason@zx2c4.com>, "Eric Biggers" <ebiggers@kernel.org>, "Ard
 Biesheuvel" <ardb@kernel.org>, linux-crypto@vger.kernel.org
In-Reply-To: <20261227233104.250660-4-Jason@zx2c4.com>
References: <20261227233104.250660-1-Jason@zx2c4.com>
 <20261227233104.250660-4-Jason@zx2c4.com>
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
Date: Sun, 27 Dec 2026 23:39:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] crypto: undeclared test_buf and TEST_BUF_LEN break
  GHASH/POLYVAL KUnit tests
--

commit bfc0a44073ee1e4e8cb574c9820861d08d93d36c
Author: Jason A. Donenfeld <Jason@zx2c4.com>

crypto: x86 - fold GHASH and POLYVAL tails into the last reduction

This commit changes the x86 AVX GHASH and POLYVAL assembly routines to
accept a byte length and fold a final partial block into the last
reduction, and adds KUnit tests exercising partial-stride inputs.

> diff --git a/lib/crypto/tests/ghash_kunit.c b/lib/crypto/tests/ghash_kuni=
t.c
> index 4d7aa79b3cb2a..792f4207e54bf 100644
> --- a/lib/crypto/tests/ghash_kunit.c
> +++ b/lib/crypto/tests/ghash_kunit.c
> @@ -58,6 +58,31 @@ static void test_ghash_allones_key_and_message(struct =
kunit *test)
>  			   sizeof(hash));
>  }
> =20
> +/* Test the one-shot interface with doing the update interface a single =
byte at
> + * a time. The input data is always right next to the unmapped guard pag=
e, to
> + * make sure that ghash() isn't reading too much, and to test alignments.
> + */
> +static void test_ghash_partial_stride(struct kunit *test)
> +{
> +	u8 expected[GHASH_BLOCK_SIZE], actual[GHASH_BLOCK_SIZE];
> +	const size_t max_len =3D 16 * GHASH_BLOCK_SIZE;
> +	u8 *end =3D test_buf + TEST_BUF_LEN;

[Severity: Medium]
Are test_buf and TEST_BUF_LEN declared anywhere?  Neither identifier exists
in the tree, so building with CONFIG_CRYPTO_LIB_GHASH_KUNIT_TEST or
CONFIG_CRYPTO_LIB_POLYVAL_KUNIT_TEST enabled fails to compile.

test_polyval_partial_stride() in lib/crypto/tests/polyval_kunit.c has the
same reference.  Both tests could allocate their guarded buffer with
alloc_guarded_buf(test, max_len) from lib/crypto/tests/test-utils.h and set
end to buf + max_len.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227233104.2506=
60-1-Jason@zx2c4.com?part=3D3
