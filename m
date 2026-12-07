Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627852;
	b=fvLattJP/H4zKJi/pIWcIMV5uYumZtfEM2aY4IICt0Fv7FMYCfgEbfKtVhiNNRSJwFUT
	 pUcGAJpv3NElLxRZPcYBFfSCBefD4C/RW8cJ73gbWL+G6cjaYPPBfB8y8YwQatjprdRRk
	 4voGZoPNN90gbHuovk3TRuJ1SGuRRwJ1LbifFZF7n8ddqNzNH5TsfGKxJGhk6lnnJneW2
	 rSDAXY21vLpOC47UNPLS/Ml+FhkZC8Bbz8CB6TJEUqdkHa2BvjlGx2l7SU30OhV0vTYGr
	 HJb0Fr/4Mcf+Wd864SSAaXAD+jiJRhA90Zm1Kb7ZkDG36mJvRgJSeKp60o4Uk7pbumQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627852;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=rcj1o+NrES25KZcByJxUuObfQjVSzGjVbxdOP0e1hCw=;
	b=wxAiH2O1Iim0XFnwywpUXenBkM3Js1F5Tcg7/baCsgrNLNy7wTT27xWGc5TRFO3Yb7aw
	 s0fN0cNtwW0knbTYxGlOWurhsD3HjRaNigimSVIhsxON0iodyCRbkcTff/Qr1ZDOspM8I
	 2XS1NiU4GCdbq7IQfUe0/4cy96qP7nbd0W8jc8v2jZcSMa9tgGnT/F8uVJdcIiq1hdpqW
	 2LHM+CT4T99Esn7+srujUwmR/TL+5s4LWg1xxISPC1BzfxXD9F9/N/zVGpp2EgzObVAcN
	 vIHpimH+TfnL54FI4Vgi7ZkKSw5fLSeTTKK9HcoHgaHfejMD33M9Zr2OscHJoedji3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ju6K4Dbg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2BEF606A321
	for <linux-crypto@vger.kernel.org>; Mon,  7 Dec 2026 07:17:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ju6K4Dbg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D741D1F0093B;
	Mon,  7 Dec 2026 07:17:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796627852;
	bh=rcj1o+NrES25KZcByJxUuObfQjVSzGjVbxdOP0e1hCw=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=ju6K4DbgC9P1D1fXY5C3VdJS+C8y2Xyb6n50bzo1l1ATIN5rgqVvIxXkg1wTTvbRJ
	 q9A0KyoFT5Ic/loWhehEwveE+oEG/W5+63Kqo3BJMU07U9G7SPGZOsb+gweNIbVpGz
	 3cRdkQnVaciKt/10CJGtEYLGwhiK2cPJ8RrpZEJNTImlelPlOy/Q4Q1l8oyF+jeac9
	 mRzDlZFUFqZ+5HyGTyv+9yJCKyeY7jckSUtD/EF9E0rZ8X7TQOv18sZGHgb7PhLKXH
	 PAj/K/Ztpn4kMTMEBv2Y+WdLCHp37NCU4F9eL7BxgkKcp96IAroBzwI9ycTNXjVRAC
	 Pg7DYG7ADoKFg==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 78B6D198004A;
	Mon,  7 Dec 2026 02:17:28 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Mon, 07 Dec 2026 02:17:28 -0500
X-ME-Sender: <xms:hV0Wa4_QMQrzOmTeM0Q-XaBk1wW2Yj5z6HBth5qUqE6_GmVfU2sPqg>
    <xme:hV0Wa7ga-Tn1jUabMKL0PbYnNCiCndHm2G33zQii9NNT8BJlutcxWH_seUGLQ3qJB
    RyYIB6gQKda9xCR9uooajicj8rFpPAtVjWlZiF1qDLUTThJ8lIx5oV9>
X-ME-Proxy-Cause: dmFkZTFj817SDJLhEG0szxCnNiFHq1iTDnBMslSPPPeGapTVk4T1gLVcBucSLI63WzFKGD
    Z7BJPcpwdv+0VyGT3WUSNhZ0FwdvTE88HHdQS9wsTx+eZOdBeUC3I2wLoGYcSNRSLL7gs/
    7fLOcdyjI6j1e6BbPH1Qt9we9cJ1v5VvTRlfDfuUKkcWH4bKkZ5Or64wfCQM1hZMLzgtR9
    L4j9/ZJWNERt5sKKpY3mrZIy0I1R0mxVBVmN1A3kPG/fBhbp2GwIR7txZ2qYjUuxbZM2kR
    rHUYcMAOlB8LyveDSIvItMpCIpwNDB4F4S5Hy+8AZXtB6S8MfO0AmAYR7cYQcU0GMWAjQO
    XWiBmq79KK4w5mLFThQtUgD+W2vN+Lp1rYjo/dTwIq2lTFL1m+rb2x/ZhSs2nG+EPEjx+w
    6d7XmGNQ8a81GVHPs7lD60wS2TvvO64c4+j2WAuROVZLxuPL8OZW5EjFfdMrI1GYqiE3aa
    ABSZfpcVphuqhro/Qi4W5vDP2IrMZogSwC5hB1yf5zGDV+2pr1616dlYH2A1oR65yMVkiX
    BS1JKRyaitGul+CaBO2km5UnfH6jNype+hlyBjhtbeHB20uUOknK2nXPCA7nZl9rjlfsnp
    AFXcH+tPIRUj8au8Cu6iIss3Ak+2PD3oBpPvmYs9YQSF8AMRDtikdnJUJLMw
X-ME-Proxy: <xmx:iF0Wa6peEPHEJTEYr3Qfo4-qv3BdVFD8oR1QPtaX--LHM4owYhl1bA>
    <xmx:iF0Wa_jw6SRduR8Gu3u7JtfE713i13tytAx-R8EIF4L_8JCOaRlKyw>
    <xmx:iF0Wa3j8zL2-Tqoh7grKOTJhru2lSs_TvuXUVXKJJfx1QxT-jJVZNA>
    <xmx:iF0Wa1h5XE--FHwk98QoBTHybfBLj09MhE6cRL7bz5fBcT6a74Forg>
    <xmx:iF0Wa3J3mkH_2ZPDoJNJpfafJtSsorSMcpk_U0zwpgc8382g4BMQWsr3>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 9FF00F8009A; Mon,  7 Dec 2026 02:17:25 -0500 (EST)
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
Date: Mon, 07 Dec 2026 08:17:05 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Eric Biggers" <ebiggers@kernel.org>, linux-crypto@vger.kernel.org
Cc: "Jason A . Donenfeld" <Jason@zx2c4.com>,
 "Herbert Xu" <herbert@gondor.apana.org.au>
Message-Id: <c6255a76-ea9d-4233-9985-a4c72c71ef77@app.fastmail.com>
In-Reply-To: <20261206205111.172248-1-ebiggers@kernel.org>
References: <20261206205111.172248-1-ebiggers@kernel.org>
Subject: Re: [PATCH] lib/crypto: tests: Add KUnit test suite for ARC4
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Sun, 6 Dec 2026, at 21:51, Eric Biggers wrote:
> Add a KUnit test suite for the ARC4 library code.
>
> Previously, the ARC4 library code was tested only indirectly via
> testmgr.c via "ecb(arc4)".  However, "ecb(arc4)" is being removed.
> Adding a KUnit test suite, which we should have had anyway, ensures that
> the ARC4 library code remains tested.
>
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>
> ---
>  lib/crypto/.kunitconfig       |   1 +
>  lib/crypto/tests/Kconfig      |   9 ++
>  lib/crypto/tests/Makefile     |   1 +
>  lib/crypto/tests/arc4_kunit.c | 271 ++++++++++++++++++++++++++++++++++
>  4 files changed, 282 insertions(+)
>  create mode 100644 lib/crypto/tests/arc4_kunit.c
>

Acked-by: Ard Biesheuvel <ardb@kernel.org>

> diff --git a/lib/crypto/.kunitconfig b/lib/crypto/.kunitconfig
> index 1be91698a6545..8ae7c02bf74fe 100644
> --- a/lib/crypto/.kunitconfig
> +++ b/lib/crypto/.kunitconfig
> @@ -9,6 +9,7 @@ CONFIG_CRYPTO_LIB_AES_CTR_KUNIT_TEST=y
>  CONFIG_CRYPTO_LIB_AES_ECB_KUNIT_TEST=y
>  CONFIG_CRYPTO_LIB_AES_GCM_KUNIT_TEST=y
>  CONFIG_CRYPTO_LIB_AES_XTS_KUNIT_TEST=y
> +CONFIG_CRYPTO_LIB_ARC4_KUNIT_TEST=y
>  CONFIG_CRYPTO_LIB_BLAKE2B_KUNIT_TEST=y
>  CONFIG_CRYPTO_LIB_BLAKE2S_KUNIT_TEST=y
>  CONFIG_CRYPTO_LIB_CHACHA_KUNIT_TEST=y
> diff --git a/lib/crypto/tests/Kconfig b/lib/crypto/tests/Kconfig
> index 98fcf053e937c..0966f758be239 100644
> --- a/lib/crypto/tests/Kconfig
> +++ b/lib/crypto/tests/Kconfig
> @@ -63,6 +63,14 @@ config CRYPTO_LIB_AES_XTS_KUNIT_TEST
>  	help
>  	  KUnit tests for the AES-XTS encryption mode.
> 
> +config CRYPTO_LIB_ARC4_KUNIT_TEST
> +	tristate "KUnit tests for ARC4" if !KUNIT_ALL_TESTS
> +	depends on KUNIT && CRYPTO_LIB_ARC4
> +	default KUNIT_ALL_TESTS
> +	select CRYPTO_LIB_BENCHMARK_VISIBLE
> +	help
> +	  KUnit tests for the ARC4 stream cipher.
> +
>  config CRYPTO_LIB_BLAKE2B_KUNIT_TEST
>  	tristate "KUnit tests for BLAKE2b" if !KUNIT_ALL_TESTS
>  	depends on KUNIT && CRYPTO_LIB_BLAKE2B
> @@ -222,6 +230,7 @@ config CRYPTO_LIB_ENABLE_ALL_FOR_KUNIT
>  	select CRYPTO_LIB_AES_ECB
>  	select CRYPTO_LIB_AES_GCM
>  	select CRYPTO_LIB_AES_XTS
> +	select CRYPTO_LIB_ARC4
>  	select CRYPTO_LIB_BLAKE2B
>  	select CRYPTO_LIB_CHACHA20POLY1305
>  	select CRYPTO_LIB_CURVE25519
> diff --git a/lib/crypto/tests/Makefile b/lib/crypto/tests/Makefile
> index 048ceb1d595db..d6151e958ccf5 100644
> --- a/lib/crypto/tests/Makefile
> +++ b/lib/crypto/tests/Makefile
> @@ -7,6 +7,7 @@ obj-$(CONFIG_CRYPTO_LIB_AES_CTR_KUNIT_TEST) += 
> aes_ctr_kunit.o aes_xctr_kunit.o
>  obj-$(CONFIG_CRYPTO_LIB_AES_ECB_KUNIT_TEST) += aes_ecb_kunit.o
>  obj-$(CONFIG_CRYPTO_LIB_AES_GCM_KUNIT_TEST) += aes_gcm_kunit.o
>  obj-$(CONFIG_CRYPTO_LIB_AES_XTS_KUNIT_TEST) += aes_xts_kunit.o
> +obj-$(CONFIG_CRYPTO_LIB_ARC4_KUNIT_TEST) += arc4_kunit.o
>  obj-$(CONFIG_CRYPTO_LIB_BLAKE2B_KUNIT_TEST) += blake2b_kunit.o
>  obj-$(CONFIG_CRYPTO_LIB_BLAKE2S_KUNIT_TEST) += blake2s_kunit.o
>  obj-$(CONFIG_CRYPTO_LIB_CHACHA_KUNIT_TEST) += chacha_kunit.o
> diff --git a/lib/crypto/tests/arc4_kunit.c 
> b/lib/crypto/tests/arc4_kunit.c
> new file mode 100644
> index 0000000000000..46a6ad4740505
> --- /dev/null
> +++ b/lib/crypto/tests/arc4_kunit.c
> @@ -0,0 +1,271 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +/*
> + * KUnit tests and benchmark for the ARC4 stream cipher.
> + *
> + * Copyright 2026 Google LLC
> + */
> +#include <crypto/arc4.h>
> +#include <kunit/test.h>
> +#include <linux/math64.h>
> +#include <linux/module.h>
> +#include <linux/preempt.h>
> +#include <linux/string.h>
> +#include <linux/timekeeping.h>
> +#include "test-utils.h"
> +
> +struct arc4_testvec {
> +	const u8 *key;
> +	unsigned int klen;
> +	const u8 *ptext;
> +	const u8 *ctext;
> +	unsigned int len;
> +};
> +
> +static const struct arc4_testvec arc4_testvecs[] = {
> +	{
> +		/* From OpenSSL */
> +		.key = "\x01\x23\x45\x67\x89\xab\xcd\xef",
> +		.klen = 8,
> +		.ptext = "\x01\x23\x45\x67\x89\xab\xcd\xef",
> +		.ctext = "\x75\xb7\x87\x80\x99\xe0\xc5\x96",
> +		.len = 8,
> +	},
> +	{
> +		/* From OpenSSL */
> +		.key = "\x00\x00\x00\x00\x00\x00\x00\x00",
> +		.klen = 8,
> +		.ptext = "\x00\x00\x00\x00\x00\x00\x00\x00",
> +		.ctext = "\xde\x18\x89\x41\xa3\x37\x5d\x3a",
> +		.len = 8,
> +	},
> +	{
> +		/* From OpenSSL */
> +		.key = "\xef\x01\x23\x45",
> +		.klen = 4,
> +		.ptext = "\x00\x00\x00\x00\x00\x00\x00\x00"
> +			 "\x00\x00\x00\x00\x00\x00\x00\x00"
> +			 "\x00\x00\x00\x00",
> +		.ctext = "\xd6\xa1\x41\xa7\xec\x3c\x38\xdf"
> +			 "\xbd\x61\x5a\x11\x62\xe1\xc7\xba"
> +			 "\x36\xb6\x78\x58",
> +		.len = 20,
> +	},
> +	{
> +		/* From OpenSSL */
> +		.key = "\x01\x23\x45\x67\x89\xab\xcd\xef",
> +		.klen = 8,
> +		.ptext = "\x12\x34\x56\x78\x9a\xbc\xde\xf0"
> +			 "\x12\x34\x56\x78\x9a\xbc\xde\xf0"
> +			 "\x12\x34\x56\x78\x9a\xbc\xde\xf0"
> +			 "\x12\x34\x56\x78",
> +		.ctext = "\x66\xa0\x94\x9f\x8a\xf7\xd6\x89"
> +			 "\x1f\x7f\x83\x2b\xa8\x33\xc0\x0c"
> +			 "\x89\x2e\xbe\x30\x14\x3c\xe2\x87"
> +			 "\x40\x01\x1e\xcf",
> +		.len = 28,
> +	},
> +	{
> +		/* From OpenSSL */
> +		.key = "\x01\x23\x45\x67\x89\xab\xcd\xef"
> +		       "\x00\x00\x00\x00\x00\x00\x00\x00",
> +		.klen = 16,
> +		.ptext = "\x01\x23\x45\x67\x89\xab\xcd\xef",
> +		.ctext = "\x69\x72\x36\x59\x1b\x52\x42\xb1",
> +		.len = 8,
> +	},
> +	{
> +		/* Minimum key length (ARC4_MIN_KEY_SIZE = 1) */
> +		.key = "\x01",
> +		.klen = 1,
> +		.ptext = "\x00\x00\x00\x00\x00\x00\x00\x00"
> +			 "\x00\x00\x00\x00\x00\x00\x00\x00",
> +		.ctext = "\x06\x08\x0e\x0e\x18\x20\x29\x29"
> +			 "\x39\x33\x49\x57\x66\x76\x87\x83",
> +		.len = 16,
> +	},
> +	{
> +		/* RFC 6229 40-bit (5-byte) key */
> +		.key = "\x01\x02\x03\x04\x05",
> +		.klen = 5,
> +		.ptext = "\x00\x00\x00\x00\x00\x00\x00\x00"
> +			 "\x00\x00\x00\x00\x00\x00\x00\x00",
> +		.ctext = "\xb2\x39\x63\x05\xf0\x3d\xc0\x27"
> +			 "\xcc\xc3\x52\x4a\x0a\x11\x18\xa8",
> +		.len = 16,
> +	},
> +};
> +
> +static void test_arc4_test_vectors(struct kunit *test)
> +{
> +	/* RFC 6229 128-bit key vector at keystream offsets 0 and 4096 */
> +	static const u8 rfc6229_key[16] = {
> +		0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07, 0x08,
> +		0x09, 0x0a, 0x0b, 0x0c, 0x0d, 0x0e, 0x0f, 0x10,
> +	};
> +	static const u8 rfc6229_ks_0[16] = {
> +		0x9a, 0xc7, 0xcc, 0x9a, 0x60, 0x9d, 0x1e, 0xf7,
> +		0xb2, 0x93, 0x28, 0x99, 0xcd, 0xe4, 0x1b, 0x97,
> +	};
> +	static const u8 rfc6229_ks_4096[16] = {
> +		0xa3, 0x6a, 0x4c, 0x30, 0x1a, 0xe8, 0xac, 0x13,
> +		0x61, 0x0c, 0xcb, 0xc1, 0x22, 0x56, 0xca, 0xcc,
> +	};
> +	/* Keystream offset 0 for 256-byte key { 0x00, 0x01, ..., 0xff } */
> +	static const u8 max_key_ks[16] = {
> +		0x5e, 0x2e, 0xb7, 0xb2, 0x0d, 0x86, 0x86, 0x4f,
> +		0x73, 0xd3, 0x9d, 0xd9, 0x5c, 0x5a, 0x15, 0x25,
> +	};
> +	const size_t long_len = 4096 + sizeof(rfc6229_ks_4096);
> +	struct arc4_ctx *ctx = alloc_buf(test, sizeof(*ctx));
> +	u8 *buf = alloc_buf(test, long_len);
> +	u8 out[32];
> +
> +	for (size_t i = 0; i < ARRAY_SIZE(arc4_testvecs); i++) {
> +		const struct arc4_testvec *tv = &arc4_testvecs[i];
> +
> +		KUNIT_ASSERT_LE(test, tv->len, sizeof(out));
> +
> +		/* Out-of-place encrypt */
> +		KUNIT_ASSERT_EQ(test, 0, arc4_setkey(ctx, tv->key, tv->klen));
> +		arc4_crypt(ctx, out, tv->ptext, tv->len);
> +		KUNIT_ASSERT_MEMEQ(test, out, tv->ctext, tv->len);
> +
> +		/* Out-of-place decrypt (also tests re-keying the same ctx) */
> +		KUNIT_ASSERT_EQ(test, 0, arc4_setkey(ctx, tv->key, tv->klen));
> +		arc4_crypt(ctx, out, tv->ctext, tv->len);
> +		KUNIT_ASSERT_MEMEQ(test, out, tv->ptext, tv->len);
> +
> +		/* In-place encrypt and decrypt */
> +		memcpy(out, tv->ptext, tv->len);
> +		KUNIT_ASSERT_EQ(test, 0, arc4_setkey(ctx, tv->key, tv->klen));
> +		arc4_crypt(ctx, out, out, tv->len);
> +		KUNIT_ASSERT_MEMEQ(test, out, tv->ctext, tv->len);
> +		KUNIT_ASSERT_EQ(test, 0, arc4_setkey(ctx, tv->key, tv->klen));
> +		arc4_crypt(ctx, out, out, tv->len);
> +		KUNIT_ASSERT_MEMEQ(test, out, tv->ptext, tv->len);
> +	}
> +
> +	/* Long keystream across multiple 256-byte state wraparounds */
> +	memset(buf, 0, long_len);
> +	KUNIT_ASSERT_EQ(test, 0,
> +			arc4_setkey(ctx, rfc6229_key, sizeof(rfc6229_key)));
> +	arc4_crypt(ctx, buf, buf, long_len);
> +	KUNIT_ASSERT_MEMEQ(test, buf, rfc6229_ks_0, sizeof(rfc6229_ks_0));
> +	KUNIT_ASSERT_MEMEQ(test, buf + 4096, rfc6229_ks_4096,
> +			   sizeof(rfc6229_ks_4096));
> +
> +	/* Maximum key length (ARC4_MAX_KEY_SIZE = 256) */
> +	for (size_t i = 0; i < ARC4_MAX_KEY_SIZE; i++)
> +		buf[i] = i;
> +	KUNIT_ASSERT_EQ(test, 0, arc4_setkey(ctx, buf, ARC4_MAX_KEY_SIZE));
> +	memset(out, 0, sizeof(max_key_ks));
> +	arc4_crypt(ctx, out, out, sizeof(max_key_ks));
> +	KUNIT_ASSERT_MEMEQ(test, out, max_key_ks, sizeof(max_key_ks));
> +}
> +
> +/* Verify incremental and zero-length arc4_crypt() calls match 
> single-shot. */
> +static void test_arc4_streaming(struct kunit *test)
> +{
> +	const size_t max_len = 512;
> +	u8 *src = alloc_rand_buf(test, max_len);
> +	u8 *expected = alloc_buf(test, max_len);
> +	u8 *out = alloc_buf(test, max_len);
> +	u8 *key = alloc_buf(test, ARC4_MAX_KEY_SIZE);
> +	struct arc4_ctx *ctx_full = alloc_buf(test, sizeof(*ctx_full));
> +	struct arc4_ctx *ctx_stream = alloc_buf(test, sizeof(*ctx_stream));
> +
> +	rand_bytes(key, 16);
> +
> +	KUNIT_ASSERT_EQ(test, 0, arc4_setkey(ctx_full, key, 16));
> +	*ctx_stream = *ctx_full;
> +	arc4_crypt(ctx_full, expected, src, max_len);
> +
> +	/* Zero-length call (including NULL pointers) must be a no-op */
> +	arc4_crypt(ctx_stream, NULL, NULL, 0);
> +	/* 1 byte at a time across 256-byte state wraparounds */
> +	for (size_t i = 0; i < max_len; i++)
> +		arc4_crypt(ctx_stream, out + i, src + i, 1);
> +	arc4_crypt(ctx_stream, NULL, NULL, 0);
> +	KUNIT_ASSERT_MEMEQ(test, out, expected, max_len);
> +	KUNIT_ASSERT_MEMEQ(test, ctx_stream, ctx_full, sizeof(*ctx_full));
> +
> +	/* Random chunk splits, both in-place and out-of-place */
> +	for (int iter = 0; iter < 50; iter++) {
> +		unsigned int klen =
> +			ARC4_MIN_KEY_SIZE +
> +			rand32() % (ARC4_MAX_KEY_SIZE - ARC4_MIN_KEY_SIZE + 1);
> +		size_t len = rand_length(max_len);
> +		bool inplace = rand_bool();
> +		size_t done = 0;
> +
> +		rand_bytes(key, klen);
> +		rand_bytes(src, len);
> +
> +		KUNIT_ASSERT_EQ(test, 0, arc4_setkey(ctx_full, key, klen));
> +		arc4_crypt(ctx_full, expected, src, len);
> +
> +		if (inplace)
> +			memcpy(out, src, len);
> +
> +		KUNIT_ASSERT_EQ(test, 0, arc4_setkey(ctx_stream, key, klen));
> +		while (done < len) {
> +			size_t n = rand_bool() ? rand_length(len - done) :
> +						 (len - done);
> +
> +			arc4_crypt(ctx_stream, out + done,
> +				   (inplace ? out : src) + done, n);
> +			done += n;
> +		}
> +		KUNIT_ASSERT_MEMEQ(test, out, expected, len);
> +		KUNIT_ASSERT_MEMEQ(test, ctx_stream, ctx_full,
> +				   sizeof(*ctx_full));
> +	}
> +}
> +
> +static void benchmark_arc4(struct kunit *test)
> +{
> +	const size_t len = 500;
> +	const size_t num_iters = 20000;
> +	struct arc4_ctx *ctx;
> +	u8 key[16] = {};
> +	u8 *data;
> +	u64 t;
> +
> +	if (!IS_ENABLED(CONFIG_CRYPTO_LIB_BENCHMARK))
> +		kunit_skip(test, "not enabled");
> +
> +	ctx = alloc_buf(test, sizeof(*ctx));
> +	data = alloc_buf(test, len);
> +	KUNIT_ASSERT_EQ(test, 0, arc4_setkey(ctx, key, sizeof(key)));
> +	memset(data, 0, len);
> +
> +	/* Warm-up */
> +	for (size_t i = 0; i < num_iters; i++)
> +		arc4_crypt(ctx, data, data, len);
> +
> +	preempt_disable();
> +	t = ktime_get_ns();
> +	for (size_t i = 0; i < num_iters; i++)
> +		arc4_crypt(ctx, data, data, len);
> +	t = ktime_get_ns() - t;
> +	preempt_enable();
> +
> +	kunit_info(test, "len=%zu: %llu MB/s", len,
> +		   div64_u64((u64)len * num_iters * 1000, t ?: 1));
> +}
> +
> +static struct kunit_case arc4_test_cases[] = {
> +	KUNIT_CASE(test_arc4_test_vectors),
> +	KUNIT_CASE(test_arc4_streaming),
> +	KUNIT_CASE(benchmark_arc4),
> +	{},
> +};
> +
> +static struct kunit_suite arc4_test_suite = {
> +	.name = "arc4",
> +	.test_cases = arc4_test_cases,
> +};
> +kunit_test_suite(arc4_test_suite);
> +
> +MODULE_DESCRIPTION("KUnit tests and benchmark for ARC4");
> +MODULE_LICENSE("GPL");
>
> base-commit: 84a878a7122a3d341e8ec2675cf9ad2d65217c6e
> -- 
> 2.98.0.rc0.2.g460126620f
