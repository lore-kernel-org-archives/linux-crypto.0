Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627858;
	b=1lfbeeRP+taga+LskQOB4PqVwSydvsf1BzHhorOAs0aSaM1MVmGgZeh0SYgPXqXWFxWS
	 5NfTMZ2coadBs+IzsysoJf5gsffC+mwxS00ZHsgwZPzLEGlI3eVj7qXHadrjBD1f9HCWe
	 IZJOwB0Q2YKqr7CMTIe8dFQvvswO6z5c+A5+mmG+RZmHGXUBbMd15Oqwztx4Fq1bsgn2y
	 l0Fce2id7IRjX8jw4QmFY/h2sAHt/06UtGn+3i/s9BOWiVE1J5xnY4okeZbC1Qgrv9ssZ
	 lMaYFXtgdq+BLh/xVUR3JwvyMVSOfKZwgnJnlDvq5aFtltSN4751T/zwiG8Or7cB6oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627858;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=+mAQ7PygEY88L/BwXjmax+/YKhe78zHjRjyIxZo2GrU=;
	b=KpCXIh+gCT8Zdwx4PJKZcMIGO3GLkx+5BRcf2zfYxzrj/0nznplWRqYIXK8UrsDJrYH7
	 gULimhqM/hgDKdOrzkAWAhQFTZVvpsTIVch/V81cXt5s3XlFSYLtWzxhe1WQfZDo1cAgF
	 gTlBj85faQWNX6ndqezrp0mMmFv5xuqcJunBBr8Op3uJkOlih2Q50AICy5IQwrSeTh+x3
	 /U/4ALiBjMGN/kN0QoaylbVUjXCWyBolTwS4FxFOwPuxb64364ovsynjE6R5b/TM99+E4
	 sfIPFXCl8a9jULYzyBkmnOL7T1rEMPkOESkJqzZYQ9gur81wPB1ad0AYcHxvyLTpSuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JAhjAp/U";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1065606A31D
	for <linux-crypto@vger.kernel.org>; Mon,  7 Dec 2026 07:17:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JAhjAp/U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCA821F00A07;
	Mon,  7 Dec 2026 07:17:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796627857;
	bh=+mAQ7PygEY88L/BwXjmax+/YKhe78zHjRjyIxZo2GrU=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=JAhjAp/UjYTT5m+hNPMDHIkyNAPTCyX/1MkNYZAcJclfsskMmsTf3CvkZ6xjWrmLC
	 WaMeAtlylbwCwohe0dr2iEUoNLvJAH927BLr77RHBF+b48lT0SESoHLqml431Ed/6O
	 U7jUNEfmpLSIuTHEkZpWYFTVfTG0Lei6vwQa0EfCASZRRs6Yp+jznF0MKDwuNY24/q
	 FHUpDd2H+tYDDmXF2oMmHOnWK6XDrMz7iNWNK/eM6M43TGikRS7HLwl73Ln3cRsJpm
	 OD+fdDmtB+1HHuDzFlLaYeY+ADrBwHc8MHhfnxPx4ZpgUucBNiEZUPq6pP2iWrU0sL
	 5qlpbtayLUUdQ==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 508CE198003A;
	Mon,  7 Dec 2026 02:17:35 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Mon, 07 Dec 2026 02:17:35 -0500
X-ME-Sender: <xms:j10Wa2ZXbMewBetlbuVYN4jF5ScoLPkDIDSRxY9nDN0Ui49OzwxfDg>
    <xme:j10Wa0OuPSHgrVork-me3E7aCR3tSlU0N5Ha-mMxFjHPIh9t_0o-QfZsxQXFb5tFw
    C6BfRYLH1cFxOBuwfIYb7Usah_6kL6Y1IS-fPlI8DA8hoD-8timmat8>
X-ME-Proxy-Cause: dmFkZTFoXq4sHS3q/c6Uzv1GANkUvXqfaJywbXmDZs9QLdo1P8pXFSVzVsypDgt7VOsKte
    cJDfqMd97h3xjQZfoVdyvumHqZbieH/r6+ZHxeTZjgmXg9EI+Bb8m5WzIUrsXEZjTDi+B1
    dYGSCGpGS+ph3f+T1dQB4F14m1A+jQ5XVbhDJn/ELf5uqS16xo4rH+qRHXxzYUhJ8Gk8Ez
    nTE/oQpJ7+6qYitxDU1OOswH33AgT7u3h6zr8Zwv/21iK19Vs6QoKF0G0xjAkGgTu7Lo3J
    YoUSUuP/kgd1q4GgoDOD0nkybXNutwnEz1p7bcYNOOcJtyDlLO3HpdLfQOJu/uK21k5NZ0
    Lkjk1s9NK4psY5+IS2JFJJ4X7JGxVdCOJoNyngjkV38pNA+SzaF6xi0Esa67NMJvcbEUnm
    7h0mBXCETB4DMGkRBZTcDWIC23zl+vze7zXAF82vjqlKDBW+2g4qb2R/IWDAhKhaKp/mGC
    ZkcgTYcMJiZHOWofDjWdXTHFfr+Toed1+bfu0j9Eb9/P0W6pdhwl0BmwQyUzoJ92/RulwL
    YIbTaJwvB7jmeS+P5qmjUxLHRGpsJQsnt1UFnQW/M2fPt6THa5dcPn2Fsmf9fjWgjuvepl
    7ORxmLARFt/eiXyclkc2Q5jjCKiU93/al43GWAshcUliTlbJNZJLP01etZIw
X-ME-Proxy: <xmx:j10WawEdIlkpkrablEwfRff456fE4Ca16UbuYOpybqYfM-IMCnzJMA>
    <xmx:j10WawMmrk8I2AHqE0-KHMaXRBdRRx12-TSKU9sQx5LEiyrYzeYVew>
    <xmx:j10Wayd0I6v3c66-TBfyrdoxNlxUTv-d3wFgLpI6vc4n1X7078CnDg>
    <xmx:j10Wa9uoCCSRch-GrCv9rqiDGBBBreXJT0bXj9dGCLXcqqZS3KwPjg>
    <xmx:j10WazlkXuhRrgmyAyddlktEc_0zb4xShuVIgbEX4EVhV9dEIt6t-1Zb>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 00B9DF80093; Mon,  7 Dec 2026 02:17:34 -0500 (EST)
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
Date: Mon, 07 Dec 2026 08:17:14 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Eric Biggers" <ebiggers@kernel.org>, linux-crypto@vger.kernel.org
Cc: "Jason A . Donenfeld" <Jason@zx2c4.com>,
 "Herbert Xu" <herbert@gondor.apana.org.au>
Message-Id: <9327c625-fa85-486a-a880-0a3fefd0ec2a@app.fastmail.com>
In-Reply-To: <20261206205106.172225-1-ebiggers@kernel.org>
References: <20261206205106.172225-1-ebiggers@kernel.org>
Subject: Re: [PATCH v2] lib/crypto: tests: Test some longer lengths in skcipher tests
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Sun, 6 Dec 2026, at 21:51, Eric Biggers wrote:
> Make test_skcipher_monte_carlo() test some data lengths up to 65536
> bytes.  Previously, it just tested data lengths up to 1024 bytes.
>
> This is needed to properly test arch-optimized implementations that
> process data in a non-preemptible context which they yield occasionally.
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

>  lib/crypto/tests/aes_cbc_cts_kunit.c      |  6 +++---
>  lib/crypto/tests/aes_cbc_kunit.c          |  6 +++---
>  lib/crypto/tests/aes_ctr_kunit.c          |  6 +++---
>  lib/crypto/tests/aes_ecb_kunit.c          |  6 +++---
>  lib/crypto/tests/aes_xctr_kunit.c         |  6 +++---
>  lib/crypto/tests/aes_xts_kunit.c          |  6 +++---
>  lib/crypto/tests/skcipher-test-template.h | 26 ++++++++++++++---------
>  scripts/crypto/gen-skcipher-testvecs.py   | 18 +++++++++++++++-
>  8 files changed, 51 insertions(+), 29 deletions(-)
>
> diff --git a/lib/crypto/tests/aes_cbc_cts_kunit.c 
> b/lib/crypto/tests/aes_cbc_cts_kunit.c
> index 2890515ded0f7..8e586c22f3b43 100644
> --- a/lib/crypto/tests/aes_cbc_cts_kunit.c
> +++ b/lib/crypto/tests/aes_cbc_cts_kunit.c
> @@ -39,9 +39,9 @@ static const size_t aes_cbc_cts_valid_key_lens[] = { 
> AES_KEYSIZE_128,
> 
>  /* This value was generated by gen-skcipher-testvecs.py. */
>  static const u8 aes_cbc_cts_monte_carlo_checksum[BLAKE2S_HASH_SIZE] = {
> -	0x9a, 0xc5, 0x99, 0xaf, 0x25, 0x2d, 0x56, 0x52, 0xd6, 0x50, 0x14,
> -	0x33, 0x61, 0x0b, 0xb6, 0x40, 0x5e, 0xc5, 0x9c, 0x8e, 0xfd, 0x6c,
> -	0xae, 0xa1, 0x1d, 0x47, 0x43, 0xd4, 0x19, 0x01, 0xc9, 0x6b,
> +	0xca, 0x23, 0x11, 0xfa, 0x5a, 0x6a, 0xcd, 0x8d, 0x81, 0xbe, 0xe4,
> +	0x6c, 0xb0, 0x7f, 0x32, 0x7a, 0x94, 0x7a, 0x30, 0x88, 0xbf, 0x43,
> +	0x46, 0x91, 0x22, 0xac, 0x99, 0x52, 0xd8, 0x8b, 0x8c, 0xbe,
>  };
>  #define SKCIPHER_MONTE_CARLO_CHECKSUM aes_cbc_cts_monte_carlo_checksum
> 
> diff --git a/lib/crypto/tests/aes_cbc_kunit.c 
> b/lib/crypto/tests/aes_cbc_kunit.c
> index 775a67b483593..4eed43e58a0fd 100644
> --- a/lib/crypto/tests/aes_cbc_kunit.c
> +++ b/lib/crypto/tests/aes_cbc_kunit.c
> @@ -42,9 +42,9 @@ static const size_t aes_cbc_valid_key_lens[] = { 
> AES_KEYSIZE_128,
> 
>  /* This value was generated by gen-skcipher-testvecs.py. */
>  static const u8 aes_cbc_monte_carlo_checksum[BLAKE2S_HASH_SIZE] = {
> -	0x87, 0xfd, 0xb4, 0x92, 0xde, 0x3e, 0x69, 0xac, 0xe2, 0x78, 0xdf,
> -	0x23, 0xbe, 0x6f, 0x2f, 0xcc, 0x32, 0x98, 0x10, 0x89, 0x63, 0x64,
> -	0x1c, 0xff, 0x76, 0xe5, 0x4f, 0x31, 0x90, 0xf3, 0x2c, 0x7a,
> +	0xce, 0x8e, 0x34, 0x8f, 0x3e, 0x04, 0xd1, 0x40, 0x26, 0x43, 0xc7,
> +	0xf4, 0x3b, 0xa2, 0x3b, 0x17, 0xfd, 0xd6, 0x45, 0x92, 0x4d, 0x8c,
> +	0x2f, 0xc3, 0x25, 0xe8, 0x05, 0xcd, 0x38, 0xaa, 0xde, 0xb1,
>  };
>  #define SKCIPHER_MONTE_CARLO_CHECKSUM aes_cbc_monte_carlo_checksum
> 
> diff --git a/lib/crypto/tests/aes_ctr_kunit.c 
> b/lib/crypto/tests/aes_ctr_kunit.c
> index 344fc9e9571db..8e62621698f73 100644
> --- a/lib/crypto/tests/aes_ctr_kunit.c
> +++ b/lib/crypto/tests/aes_ctr_kunit.c
> @@ -37,9 +37,9 @@ static const size_t aes_ctr_valid_key_lens[] = { 
> AES_KEYSIZE_128,
> 
>  /* This value was generated by gen-skcipher-testvecs.py. */
>  static const u8 aes_ctr_monte_carlo_checksum[BLAKE2S_HASH_SIZE] = {
> -	0x1e, 0x14, 0xcd, 0x03, 0x44, 0x7d, 0x85, 0xa3, 0x4b, 0xdc, 0x97,
> -	0xd4, 0xb8, 0x0d, 0x06, 0xd8, 0x53, 0x66, 0x75, 0xde, 0x62, 0xd5,
> -	0x4e, 0x01, 0xc8, 0xf0, 0x1b, 0xb6, 0xbd, 0xc6, 0xd8, 0x9e,
> +	0x0e, 0xc1, 0xfb, 0xb4, 0x40, 0xf6, 0xfa, 0x54, 0x40, 0xd7, 0x50,
> +	0x5f, 0xc5, 0xc3, 0x15, 0x0f, 0x69, 0x85, 0x8a, 0xc3, 0x61, 0x6d,
> +	0xc7, 0xd3, 0xba, 0xd8, 0x11, 0x00, 0x8d, 0x67, 0xc0, 0xfc,
>  };
>  #define SKCIPHER_MONTE_CARLO_CHECKSUM aes_ctr_monte_carlo_checksum
> 
> diff --git a/lib/crypto/tests/aes_ecb_kunit.c 
> b/lib/crypto/tests/aes_ecb_kunit.c
> index b73e2c7f725a4..a9e1194267a0c 100644
> --- a/lib/crypto/tests/aes_ecb_kunit.c
> +++ b/lib/crypto/tests/aes_ecb_kunit.c
> @@ -42,9 +42,9 @@ static const size_t aes_ecb_valid_key_lens[] = { 
> AES_KEYSIZE_128,
> 
>  /* This value was generated by gen-skcipher-testvecs.py. */
>  static const u8 aes_ecb_monte_carlo_checksum[BLAKE2S_HASH_SIZE] = {
> -	0xf7, 0x96, 0x84, 0x87, 0xc7, 0xcb, 0x57, 0xb5, 0xb3, 0x5a, 0xbe,
> -	0x57, 0xf6, 0x0e, 0x90, 0x3a, 0x8e, 0x64, 0xd8, 0x7f, 0xbc, 0x3e,
> -	0x8f, 0x6f, 0x57, 0x32, 0xc2, 0x56, 0x73, 0x44, 0xf1, 0x9a,
> +	0xb7, 0x08, 0x5a, 0x02, 0x46, 0x4c, 0x97, 0x36, 0x06, 0x61, 0x0f,
> +	0x88, 0x1e, 0x0b, 0x74, 0xe9, 0x49, 0x29, 0x0b, 0x97, 0x5b, 0x4e,
> +	0xe6, 0x8e, 0xf2, 0x49, 0x57, 0x0e, 0xad, 0x47, 0xea, 0x13,
>  };
>  #define SKCIPHER_MONTE_CARLO_CHECKSUM aes_ecb_monte_carlo_checksum
> 
> diff --git a/lib/crypto/tests/aes_xctr_kunit.c 
> b/lib/crypto/tests/aes_xctr_kunit.c
> index 86fe4356cb66e..20056d192d5ce 100644
> --- a/lib/crypto/tests/aes_xctr_kunit.c
> +++ b/lib/crypto/tests/aes_xctr_kunit.c
> @@ -48,9 +48,9 @@ static const size_t aes_xctr_valid_key_lens[] = { 
> AES_KEYSIZE_128,
> 
>  /* This value was generated by gen-skcipher-testvecs.py. */
>  static const u8 aes_xctr_monte_carlo_checksum[BLAKE2S_HASH_SIZE] = {
> -	0x40, 0xc0, 0x13, 0x02, 0xc6, 0x12, 0x5c, 0x86, 0xce, 0x85, 0x9d,
> -	0xcb, 0x8f, 0x9b, 0xda, 0x17, 0x6f, 0x15, 0x73, 0x71, 0x0f, 0x6c,
> -	0x68, 0x41, 0xb5, 0x7d, 0x29, 0xe9, 0xb1, 0xb5, 0xa4, 0xb5,
> +	0xb8, 0xea, 0x04, 0xc7, 0xbc, 0xf2, 0x45, 0x35, 0x23, 0x69, 0x3a,
> +	0x45, 0xec, 0xca, 0xe3, 0x3e, 0xcc, 0xd1, 0x3d, 0xb0, 0x6d, 0xc9,
> +	0x2f, 0xe6, 0x80, 0xf1, 0xe5, 0x07, 0x96, 0xa9, 0x97, 0xa2,
>  };
>  #define SKCIPHER_MONTE_CARLO_CHECKSUM aes_xctr_monte_carlo_checksum
> 
> diff --git a/lib/crypto/tests/aes_xts_kunit.c 
> b/lib/crypto/tests/aes_xts_kunit.c
> index b45741567d2f6..3c699950604ab 100644
> --- a/lib/crypto/tests/aes_xts_kunit.c
> +++ b/lib/crypto/tests/aes_xts_kunit.c
> @@ -41,9 +41,9 @@ static const size_t aes_xts_valid_key_lens[] = { 2 * 
> AES_KEYSIZE_128,
> 
>  /* This value was generated by gen-skcipher-testvecs.py. */
>  static const u8 aes_xts_monte_carlo_checksum[BLAKE2S_HASH_SIZE] = {
> -	0x24, 0x93, 0x8f, 0x89, 0x72, 0x6f, 0xfb, 0x59, 0x4a, 0xea, 0x32,
> -	0x74, 0x15, 0x6a, 0x8f, 0x9a, 0xba, 0xde, 0x9e, 0xc3, 0x5c, 0x58,
> -	0x98, 0xa9, 0xb6, 0x9f, 0xeb, 0xe5, 0xfb, 0x3a, 0xf0, 0x87,
> +	0x42, 0x47, 0xac, 0xd1, 0x0c, 0x0d, 0x0b, 0x14, 0x8e, 0xcb, 0x04,
> +	0x9b, 0x74, 0xc6, 0xee, 0xe1, 0xff, 0xe4, 0x86, 0xed, 0x38, 0x93,
> +	0xba, 0xde, 0x61, 0x58, 0x83, 0x34, 0xb5, 0xe2, 0x4d, 0x84,
>  };
>  #define SKCIPHER_MONTE_CARLO_CHECKSUM aes_xts_monte_carlo_checksum
> 
> diff --git a/lib/crypto/tests/skcipher-test-template.h 
> b/lib/crypto/tests/skcipher-test-template.h
> index e68be28b003b9..6053bc407c001 100644
> --- a/lib/crypto/tests/skcipher-test-template.h
> +++ b/lib/crypto/tests/skcipher-test-template.h
> @@ -394,21 +394,26 @@ static void test_skcipher_all_key_lens(struct 
> kunit *test)
> 
>  /*
>   * Monte-Carlo test.  This deterministically generates random inputs 
> for every
> - * valid data length up to 1024 bytes, encrypts them, verifies 
> decryption, and
> - * computes and verifies the checksum of all the computed ciphertexts. 
>  The
> - * expected checksum was computed using an independent implementation 
> of the
> - * algorithm (see scripts/crypto/gen-skcipher-testvecs.py), so this 
> test
> - * provides known-answer test coverage for many inputs at once.
> + * valid data length up to 1024 bytes as well as some longer lengths 
> up to 64
> + * KiB, encrypts them, verifies decryption, and computes and verifies 
> the
> + * checksum of all the computed ciphertexts.  The expected checksum 
> was computed
> + * using an independent implementation of the algorithm (see
> + * scripts/crypto/gen-skcipher-testvecs.py), so this test provides 
> known-answer
> + * test coverage for many inputs at once.
>   */
>  static void test_skcipher_monte_carlo(struct kunit *test)
>  {
> -	const size_t max_data_len = 1024;
> +	static const size_t extra_lens[] = {
> +		4096,  4111,  8192,  16384, 16400, 32752, 32767,
> +		32768, 32769, 32784, 49152, 65520, 65535, 65536,
> +	};
> +	const size_t max_data_len = 65536;
>  	u8 raw_key[SKCIPHER_MAX_KEY_LEN];
>  	u8 orig_iv[SKCIPHER_IV_BUF_SIZE];
>  	u8 iv[SKCIPHER_IV_BUF_SIZE];
> -	u8 *pt = alloc_buf(test, max_data_len);
> -	u8 *ct = alloc_buf(test, max_data_len);
> -	u8 *decrypted = alloc_buf(test, max_data_len);
> +	u8 *pt = alloc_guarded_buf(test, max_data_len);
> +	u8 *ct = alloc_guarded_buf(test, max_data_len);
> +	u8 *decrypted = alloc_guarded_buf(test, max_data_len);
>  	struct SKCIPHER_KEY *key = alloc_buf(test, sizeof(*key));
>  	struct blake2s_ctx checksum_ctx;
>  	u8 actual_checksum[BLAKE2S_HASH_SIZE];
> @@ -428,7 +433,8 @@ static void test_skcipher_monte_carlo(struct kunit 
> *test)
> 
>  	blake2s_init(&checksum_ctx, BLAKE2S_HASH_SIZE);
> 
> -	for (size_t data_len = 0; data_len <= max_data_len; data_len++) {
> +	for (size_t i = 0; i < 1025 + ARRAY_SIZE(extra_lens); i++) {
> +		size_t data_len = i <= 1024 ? i : extra_lens[i - 1025];
>  		size_t key_len;
> 
>  		if (!skcipher_is_data_len_valid(data_len))
> diff --git a/scripts/crypto/gen-skcipher-testvecs.py 
> b/scripts/crypto/gen-skcipher-testvecs.py
> index 8e2d8c6be59b3..e97a51183de22 100755
> --- a/scripts/crypto/gen-skcipher-testvecs.py
> +++ b/scripts/crypto/gen-skcipher-testvecs.py
> @@ -141,7 +141,23 @@ MODES = {
>  def gen_monte_carlo_checksum(alg):
>      encrypt, key_lens, iv_size, min_data_len, data_len_align = 
> MODES[alg]
>      blake2s = hashlib.blake2s()
> -    for data_len in range(1025):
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
>          if data_len < min_data_len or data_len % data_len_align != 0:
>              continue
>          rng = Rng(data_len)
>
> base-commit: 84a878a7122a3d341e8ec2675cf9ad2d65217c6e
> -- 
> 2.98.0.rc0.2.g460126620f
