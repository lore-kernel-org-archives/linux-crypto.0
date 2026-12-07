Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627868;
	b=0NvXv1qrvVIrvqBbQVEsk5JlhToxtpThf6vzAQEd+pRtWBndMduERyPTx87tkooaWTwi
	 ZS2yXegFw/KEyjFuEKN67dJthcu7LXtpoCltTAAYKgRswQBMhb767fvBJtVij0VONh4W+
	 O8NnFaIuoRXF+13QA/GtCO5pkb/ry7NKz/NlvOALo76WGrtC67CgHwet+WNovBnlOAM9Y
	 eX3OXH37LVhslSaERxlyP/f++E6OElQQvhakoe/Bk/1Ok5ywNQ/wigZEUSpZ6It/cfX9L
	 gCy4hDq0cwltjfeKw5zDaCthX8kfKaRcKFwBVIoI+SsYPmYpKNTu9ufcw8Tc7Uqt6tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627868;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=BUB5BKHew8FSQNeXJe4SNSQ7wLqrs3Bf6hm4mV7IikY=;
	b=M4XFc+B2txEoFs0fr0CUOTzu4KY7D118UkwZ5Pb9M39d8yqzjLDo4heRME7h3jzAEP0S
	 Gm6O7TFSiDw2yRaJuK7yNrYIz3ovhKXjr79aI8HMpXW7KzhCuCXip7YFPVrm9MU4duyy0
	 mkdt5asvFFTdaaShOVMwWVm/vCCB/1R/55SgF7ia34qpR2Inrarng8xdd1zAnOBrGj2kn
	 iRRLRDTTz2Ixncm9vlyLj30YSZNtJv2qIvjN9+rj2SPNKHSyuNh2NIDWuqu5xXcCaGQag
	 lKYSXjZVJAt1Z0gFltzwPW7NVeyjKsbIYZK+9ZFUX0AzPIXbsdolGEezkqHDh4ERybw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OHkJo53H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D5DE606A31F
	for <linux-crypto@vger.kernel.org>; Mon,  7 Dec 2026 07:17:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OHkJo53H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83BD01F00936;
	Mon,  7 Dec 2026 07:17:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796627868;
	bh=BUB5BKHew8FSQNeXJe4SNSQ7wLqrs3Bf6hm4mV7IikY=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=OHkJo53HOxSem5fVFFBj8nUcPfybotBWLC4aUL5+o9SwlP2xxinCJ6nhLexdUvxCG
	 XHyUJopHGRqp6oHj+On0rD9BRJKqrqkl0wJNxIcGHlnytuG6zbS4Mrh05HI2Z2O+0m
	 n+NrZTRgJIAl4d9F2gztYn6OfUghy/5rNB6Qz2xTqKA5ATaSdX9LAuxz1RqivhkhD4
	 yWabwYbz5yQPXpbs0HofgydbJhBvvpzOtTxGUwnT2v2mBaimh8gCO+LpPTS/+b+/sT
	 5v4L3PMN4IrHUmM0RrHR6nJjU/91+JCrQslrmyCWxplimzWDdvSK2ov7+xGDOdYuvx
	 d2ezRhVf2/58A==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id F1511198003A;
	Mon,  7 Dec 2026 02:17:45 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Mon, 07 Dec 2026 02:17:45 -0500
X-ME-Sender: <xms:mV0Wa_ZStdrB9gWqOB_MaYa_cqdLNI0OWwzKuZxPxIuF-O7toxgVeg>
    <xme:mV0Wa5MqFLIt8kFo1SYytMs5psW63E1yOpcZv1nxDC0ewWmKqwxr8ZbP-9WKfUM8h
    QajUFazKAOrR7tf2cHTfeGP-nhOaZyThgDWAk1Pp5YesBXdL5s8i_wo>
X-ME-Proxy-Cause: dmFkZTFzXcnRb5Blwhu50pPjLCNkjRfqyvK+gdKxryRQb10zSYfwEOJ7SS1pc30GuWoRUj
    seNPdYY3cnKdshz0hP0WXKqTFwxZRa3sSRA5NelZ5jrRDjz/0/wQW+TIPau916kDTupJ0e
    T79pos2bzjo8I5P1cXhpjzxhgmvLhwVSXUUclXi7AJQvCOASaJ4a3ss5FhlkPeiVX/DqiM
    F6qbHFwqzspjzizDI1X5yukW5H9eNBTdHWmg0IHKz3tsXNKrzS+xXI0AGJursnj13Ij+4/
    aWfjjqX1Fjuo7fIZqb7CVyO9GTNTGweRFAdsy7enzq7JFMXozsHtY/zAlSA+3wKcW9ozSH
    IqkQRpdGsZN75Px3biI4XtBqRvsKZR0Khjm6OBxAgT86XtBsC47KA+4UY96QV/0XISCkxG
    G9EPpl+RGny/hNij20PbU3amFvzqrDB/ULwxHyRxoXu3rSUVqk+tonwaZ6yyS+sNAGyoX5
    nx2kPBAv38mvLnbMR/bc6uqBTpn/KXoMxoRf7HUXkvY3l3PVFW8v2gj1Sx7OgGuYNfVsN2
    aLMdNXuKgDB7SjmwXQLjdwlBCGqygrlNYO5Qz6kwWtYc6VEhVEr1OMoAWUeyev4/dOw41D
    wnNqY2DJPtHOuKk1hsvw2SG7G9MBU+h5nzh7i0/b5oEIijr1NrI4qhcjOIIw
X-ME-Proxy: <xmx:mV0Wa5Eg4EgGWOgD9MipeCnJPNDg8cY0HLtVVCnExYC9xrOzLjLH6w>
    <xmx:mV0Wa1MKiUOUuMZN33b-zOkvh07xi5VrP49MU2U4SzYYxHeHMy-2gg>
    <xmx:mV0WazeKNgKb34kyhttykVQnPycrDeqFHxtK7B9_rQcw-u0FvgSkNQ>
    <xmx:mV0Wa6ttu5N5QDn0zxVJjrETtWAQ63OclitK_wGe0oHEf5XutbrMUQ>
    <xmx:mV0Wa8kQD-Sg3KmbHaT3Pji37RBtxUJ5RhRfwhOl9OMAD6kRwMVjYpZz>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 555D1F80096; Mon,  7 Dec 2026 02:17:45 -0500 (EST)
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
Date: Mon, 07 Dec 2026 08:17:24 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Eric Biggers" <ebiggers@kernel.org>, linux-crypto@vger.kernel.org
Cc: "Jason A . Donenfeld" <Jason@zx2c4.com>,
 "Herbert Xu" <herbert@gondor.apana.org.au>
Message-Id: <3ef4bc13-dec0-4c10-8ee6-61709e056530@app.fastmail.com>
In-Reply-To: <20261206205025.171960-1-ebiggers@kernel.org>
References: <20261206205025.171960-1-ebiggers@kernel.org>
Subject: Re: [PATCH v2] lib/crypto: tests: Test some longer lengths in AEAD tests
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Sun, 6 Dec 2026, at 21:50, Eric Biggers wrote:
> Make test_aead_monte_carlo() test some en/decrypted and associated data
> lengths up to 65536 bytes.  Previously, it just tested en/decrypted data
> lengths up to 1024 bytes and associated data lengths up to 292 bytes.
>
> This is needed to properly test arch-optimized implementations that
> process data in a non-preemptible context which they yield occasionally,
> such as the x86 AES-GCM code.
>
> Switch to alloc_guarded_buf(), which uses vmalloc(), to avoid
> error-prone order-4 allocations.
>
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>
> ---
>
> v2: avoided order-4 allocations.
>

Acked-by: Ard Biesheuvel <ardb@kernel.org>

>  lib/crypto/tests/aead-test-template.h | 29 ++++++++++++++++++---------
>  lib/crypto/tests/aes_ccm_kunit.c      |  6 +++---
>  lib/crypto/tests/aes_gcm_kunit.c      |  6 +++---
>  scripts/crypto/gen-aead-testvecs.py   | 20 ++++++++++++++++--
>  4 files changed, 43 insertions(+), 18 deletions(-)
>
> diff --git a/lib/crypto/tests/aead-test-template.h 
> b/lib/crypto/tests/aead-test-template.h
> index 7689567c86f9b..3971ba0223c24 100644
> --- a/lib/crypto/tests/aead-test-template.h
> +++ b/lib/crypto/tests/aead-test-template.h
> @@ -738,20 +738,28 @@ static void test_aead_inplace(struct kunit *test)
> 
>  /*
>   * Monte-Carlo test for AEAD algorithms.  This deterministically generates
> - * random AEAD inputs, encrypts them, verifies decryption, and computes and
> - * verifies the checksum of all computed (ciphertext, tag) pairs.
> + * random AEAD inputs for every en/decrypted data length up to 1024 bytes and
> + * every associated data length up to 292 bytes as well as some longer lengths
> + * up to 64 KiB for both, encrypts them, verifies decryption, and computes and
> + * verifies the checksum of all computed (ciphertext, tag) pairs.  The expected
> + * checksum was computed using an independent implementation of the algorithm
> + * (see scripts/crypto/gen-aead-testvecs.py).
>   */
>  static void test_aead_monte_carlo(struct kunit *test)
>  {
> -	const size_t max_data_len = 1024;
> -	const size_t max_ad_len = 293;
> +	static const size_t extra_lens[] = {
> +		4096,  4111,  8192,  16384, 16400, 32752, 32767,
> +		32768, 32769, 32784, 49152, 65520, 65535, 65536,
> +	};
> +	const size_t max_data_len = 65536;
> +	const size_t max_ad_len = 65536;
>  	u8 raw_key[AEAD_MAX_KEY_LEN];
>  	u8 nonce[AEAD_MAX_NONCE_LEN];
>  	u8 tag[AEAD_MAX_TAG_LEN];
> -	u8 *pt = alloc_buf(test, max_data_len);
> -	u8 *ct = alloc_buf(test, max_data_len);
> -	u8 *decrypted = alloc_buf(test, max_data_len);
> -	u8 *ad = alloc_buf(test, max_ad_len);
> +	u8 *pt = alloc_guarded_buf(test, max_data_len);
> +	u8 *ct = alloc_guarded_buf(test, max_data_len);
> +	u8 *decrypted = alloc_guarded_buf(test, max_data_len);
> +	u8 *ad = alloc_guarded_buf(test, max_ad_len);
>  	struct AEAD_KEY *key = alloc_buf(test, sizeof(*key));
>  	struct blake2s_ctx checksum_ctx;
>  	u8 actual_checksum[BLAKE2S_HASH_SIZE];
> @@ -759,8 +767,9 @@ static void test_aead_monte_carlo(struct kunit *test)
> 
>  	blake2s_init(&checksum_ctx, BLAKE2S_HASH_SIZE);
> 
> -	for (size_t data_len = 0; data_len <= max_data_len; data_len++) {
> -		size_t ad_len = data_len % max_ad_len;
> +	for (size_t i = 0; i < 1025 + ARRAY_SIZE(extra_lens); i++) {
> +		size_t data_len = i <= 1024 ? i : extra_lens[i - 1025];
> +		size_t ad_len = data_len <= 1024 ? data_len % 293 : data_len;
>  		size_t key_len =
>  			AEAD_VALID_KEY_LENS[data_len %
>  					    ARRAY_SIZE(AEAD_VALID_KEY_LENS)];
> diff --git a/lib/crypto/tests/aes_ccm_kunit.c 
> b/lib/crypto/tests/aes_ccm_kunit.c
> index e8f2b34460173..497c95d051d31 100644
> --- a/lib/crypto/tests/aes_ccm_kunit.c
> +++ b/lib/crypto/tests/aes_ccm_kunit.c
> @@ -251,9 +251,9 @@ static const size_t aes_ccm_valid_tag_lens[] = { 4, 
> 6, 8, 10, 12, 14, 16 };
> 
>  /* This value was generated by gen-aead-testvecs.py. */
>  static const u8 aes_ccm_monte_carlo_checksum[BLAKE2S_HASH_SIZE] = {
> -	0x70, 0x1c, 0xde, 0xa4, 0xe2, 0x03, 0x50, 0xb2, 0xf5, 0x9e, 0x61,
> -	0x66, 0xe4, 0xe5, 0x13, 0x1a, 0x00, 0x95, 0x34, 0x03, 0xb7, 0x61,
> -	0x2c, 0xdb, 0xc3, 0x15, 0x36, 0x84, 0x93, 0x7f, 0xb4, 0x5b,
> +	0x71, 0xed, 0x72, 0xa2, 0x5a, 0xdf, 0xd3, 0xe6, 0x79, 0x17, 0x82,
> +	0xf7, 0x83, 0x97, 0x22, 0x4a, 0xe2, 0x11, 0xf9, 0xff, 0x9c, 0x0a,
> +	0x56, 0xc2, 0x8e, 0x12, 0xfb, 0x41, 0xbc, 0xff, 0xe1, 0x53,
>  };
>  #define AEAD_MONTE_CARLO_CHECKSUM aes_ccm_monte_carlo_checksum
> 
> diff --git a/lib/crypto/tests/aes_gcm_kunit.c 
> b/lib/crypto/tests/aes_gcm_kunit.c
> index 6959d86b316a7..6e73327833d9a 100644
> --- a/lib/crypto/tests/aes_gcm_kunit.c
> +++ b/lib/crypto/tests/aes_gcm_kunit.c
> @@ -448,9 +448,9 @@ static const size_t aes_gcm_valid_tag_lens[] = { 4, 
> 8, 12, 13, 14, 15, 16 };
> 
>  /* This value was generated by gen-aead-testvecs.py. */
>  static const u8 aes_gcm_monte_carlo_checksum[BLAKE2S_HASH_SIZE] = {
> -	0x6d, 0xd0, 0x6e, 0x6b, 0xde, 0x3e, 0x92, 0x9f, 0xae, 0x1f, 0xf1,
> -	0x84, 0x99, 0x5a, 0x9e, 0x7b, 0xfe, 0x20, 0x9e, 0x22, 0x7c, 0x5f,
> -	0x15, 0xb3, 0x59, 0x89, 0xd0, 0xb7, 0x74, 0x5d, 0xd2, 0xa5,
> +	0x03, 0xd7, 0xff, 0xd2, 0x7d, 0x77, 0x15, 0xdc, 0x4a, 0x72, 0x85,
> +	0xbf, 0x03, 0x42, 0xa9, 0x06, 0x63, 0x98, 0x76, 0x52, 0xf1, 0x03,
> +	0x92, 0x8f, 0x09, 0xf5, 0xd4, 0x01, 0xdd, 0x72, 0x66, 0x73,
>  };
>  #define AEAD_MONTE_CARLO_CHECKSUM aes_gcm_monte_carlo_checksum
> 
> diff --git a/scripts/crypto/gen-aead-testvecs.py 
> b/scripts/crypto/gen-aead-testvecs.py
> index d77d646f75b54..73728fb21feaa 100755
> --- a/scripts/crypto/gen-aead-testvecs.py
> +++ b/scripts/crypto/gen-aead-testvecs.py
> @@ -28,8 +28,24 @@ def rand_bytes(length):
>  # pairs concatenated to each other; and print the checksum as a C 
> struct.
>  def gen_monte_carlo_checksum(alg):
>      blake2s = hashlib.blake2s()
> -    for data_len in range(1025):
> -        ad_len = data_len % 293
> +    extra_lens = [
> +        4096,
> +        4111,
> +        8192,
> +        16384,
> +        16400,
> +        32752,
> +        32767,
> +        32768,
> +        32769,
> +        32784,
> +        49152,
> +        65520,
> +        65535,
> +        65536,
> +    ]
> +    for data_len in list(range(1025)) + extra_lens:
> +        ad_len = data_len % 293 if data_len <= 1024 else data_len
>          pt = rand_bytes(data_len)
>          ad = rand_bytes(ad_len)
>          if alg == "aes-ccm":
>
> base-commit: 84a878a7122a3d341e8ec2675cf9ad2d65217c6e
> -- 
> 2.98.0.rc0.2.g460126620f
