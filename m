Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671707;
	b=Se+QlseckEKxCE3TQ+VScLDeATjQYL9w5g2jscFiQvqCIDoFZQDCRc0fmUGUOoiWh5xe
	 ehXDJoNkt9ge65ZxkA/9U8XavMYMBW8tn+SWm3COFaWO1rhtP2vxViloiTCjJCS8obXZB
	 KzkLa026uiu32PwonGIM8vi/K8M+tMWb+OMx41lcktBtqy6tipFmuhsR6N+v38B3dZDc1
	 tF6LL/7l5uFrizvdzJJKZKteRtG+jv2S9jAj/hQMqOqfJQZYQJjcztot/nSgb3vrknkWi
	 lvkuzGApw1h026VYWLbg76t4OkXSfL2J45L+ArTxfbMRaR32QmVqAbjN7DxzXP9vhMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671707;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=+CSXGOtFCg3c449hrb17J6Ka5YqLDGquo+e4HfCEmmo=;
	b=j9HfvClO07tMPLxrplqLE9DGmHjY3hhZqsEgxDcC4VoeFgxJ2DscRC5PS0IK7Lwqware
	 +oPgPePKMn/ijL0nFdoFmWahUW/l3EjJIY5OZh3Z2eDEGmhP00bvuqSrUzfWdyAcRzNgn
	 IgURLVuH4djYUmdJ+9uiYpgQGkyLIpmYsQS5PUgXpOtfq2SPBJuuqQ4t+w1hXLCx+rPV9
	 2wFoaxZ3KR6CQUXUHv4V1lrj5/1+AOf+jVqqL1IsEJ8IcqY7m1YeNg+qLhXENjfr/9MSK
	 d5Um3w5b0WDbFcFNdi1pYtBkLHScd+68iL94N3owyVdNJLxi+rgM59ACdCyTVGG8ukg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KiOMvug3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 569BB606A686
	for <linux-crypto@vger.kernel.org>; Mon,  7 Dec 2026 19:28:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KiOMvug3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9022F1F00A18;
	Mon,  7 Dec 2026 19:28:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671706;
	bh=+CSXGOtFCg3c449hrb17J6Ka5YqLDGquo+e4HfCEmmo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KiOMvug3uXhyafmFXXlAdSwi2s/Eie9g81eAPwMyDOocxDgEVu++gymZLqHgHC0Me
	 wd6zue1moF6fVOXIUGlg+Cruzpdj8CkzQoDbiq0XHzIXtjSsBPEeGrgl0ZT9AtqeE4
	 ePXqEwHppn08ssfcEZ32XaJKtD7cQOfH8NBT/n3sGLWNtdL5jpTVgHNa6vDDc746j4
	 JE5eAvgTBmXu0MXRQwMPblrPIXydjcQVzZsBG2I+b9xAhwowdV/pcCkPnhqrIpVayn
	 iySRNlhGQ4aDhWAGog6ucagzERaVRqnkDI7uwmrbZ9Q2KoGInc1BAuzad4uQspn8IE
	 vizKNvZ6NhmAQ==
Message-ID: <sashiko-outbox-254885@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] lib/crypto: tests: Add KUnit test suite for
 Adiantum
Reply-To: sashiko-reviews@lists.linux.dev
To: "Laveesh Bansal" <laveeshb@laveeshbansal.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "Eric
 Biggers" <ebiggers@kernel.org>
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>, "Ard Biesheuvel" <ardb@kernel.org>, "David
 S. Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org
In-Reply-To: <20261207180601.58663-3-laveeshb@laveeshbansal.com>
References: <20261207180601.58663-1-laveeshb@laveeshbansal.com>
 <20261207180601.58663-3-laveeshb@laveeshbansal.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:28:26 +0000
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
- [Low] lib/crypto: tests: alloc_guarded_buf() called in loops in
  adiantum_kunit
--

commit 3d0c740bd1939143f062972048e9faecb7ee939e
Author: Laveesh Bansal <laveeshb@laveeshbansal.com>

lib/crypto: tests: Add KUnit test suite for Adiantum

This commit adds a KUnit test suite for the Adiantum library along with its
Kconfig, Makefile, and .kunitconfig entries, test vectors, and a Python
script to generate them.

> diff --git a/lib/crypto/tests/adiantum_kunit.c b/lib/crypto/tests/adiantu=
m_kunit.c
> new file mode 100644
> index 0000000000000..4bfb2b2f864dd
> --- /dev/null
> +++ b/lib/crypto/tests/adiantum_kunit.c
> @@ -0,0 +1,166 @@

[ ... ]

> +static void test_vectors(struct kunit *test)
> +{
> +	struct adiantum_key *key =3D alloc_buf(test, sizeof(*key));
> +
> +	for (size_t i =3D 0; i < ARRAY_SIZE(adiantum_test_vectors); i++) {
> +		const int nrounds =3D adiantum_test_vectors[i].nrounds;
> +		const size_t len =3D adiantum_test_vectors[i].len;
> +		u8 raw_key[ADIANTUM_KEY_SIZE], tweak[ADIANTUM_TWEAK_SIZE];
> +		u8 *plaintext =3D alloc_guarded_buf(test, len);
> +		u8 *ciphertext =3D alloc_guarded_buf(test, len);
> +		u8 *decrypted =3D alloc_guarded_buf(test, len);

[ ... ]

> +static void test_incremental(struct kunit *test)
> +{
> +	struct adiantum_key *key =3D alloc_buf(test, sizeof(*key));
> +	u8 *plaintext =3D alloc_buf(test, MAX_LEN);
> +	u8 *expected =3D alloc_buf(test, MAX_LEN);
> +
> +	for (size_t len =3D ADIANTUM_MIN_LEN; len <=3D MAX_LEN;
> +	     len +=3D (len < 300 ? 1 : 67)) {
> +		const int nrounds =3D (len % 2) ? 12 : 20;
> +		u8 raw_key[ADIANTUM_KEY_SIZE], tweak[ADIANTUM_TWEAK_SIZE];
> +		u8 *dst =3D alloc_guarded_buf(test, len);

[Severity: Low]
Should the alloc_guarded_buf() calls be hoisted out of the loops in
test_vectors() and test_incremental()?

alloc_guarded_buf() allocates vmalloc() pages and defers vfree() until the
test case exits.  Calling it inside these loops keeps 108 mappings alive in
test_vectors() and 355 in test_incremental(), which on 64 KiB page kernels
pins about 22 MiB and reserves about 44 MiB of vmalloc space.

Hoisting alloc_guarded_buf() before each loop and slicing backward from the
end of the buffer per iteration, as other tests in lib/crypto/tests/ do,
preserves the trailing guard page while cutting the vmalloc() allocations
from 463 to 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207180601.5866=
3-1-laveeshb@laveeshbansal.com?part=3D2
