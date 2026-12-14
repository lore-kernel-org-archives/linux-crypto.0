Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265094;
	b=zlZR3thgHx3pCZ7M2V2Ob1ncdCrYyhZ3ED076DKswWSCB0HTsP4GZdyMsm1KwjVULLAs
	 rsJSWu4RLHOF0H+b3fhTm5733QzD9e2oV2Qh+9BxTMNA9g0EeHQezHgDGyemqjAP155Ko
	 KoGS93EB6QeNsBsYC/ecRP/8jozEy1l2h1ccShBRVx/4FzPXynsBoHKlf2yQGKzlE5tF+
	 Ge9wKgc/QPGltBTpxViyM3HRbU1XziHE7mRyaNq8GmNKQDK9VInyU/gk+to0IlN4HjTtb
	 T+RY4+hHZYuxw7MeRNkT2V3MCTm1zx9VONS/fGSejrxrpvFLPEpYS9J2hT3Y6rFVA+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265094;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=SYNeiMQvlQqbKlBVjdPekLbI9NIpGY0DgFDgv9rA5/s=;
	b=CAgqkojxeItVNmL9hffDsJ2qPAmoBmNqm+aDg0w34Pm8rdCYsH3MI1n/w5Ht/INAF8rg
	 4KYs959nyNTQlqUFg8h8BRVojEiIl4kkauFZqcBMprfkDbHH/zRWqiDsbvAlEreEFq8hv
	 TMvGBwarBTgzuSQny9bOY2yJZG35i18mWDZcXHZ65AJJlvzeNvjqMmoVYMR5quYqiXtrM
	 NkQmgPkyil5UZH1zWXJc93qsklk7Nf7smYNnpKb5jPtj7XHzJm+i3RUCoHVN5TY0S+ttS
	 pkdRJb9dfJSyeeay3CFGS4qCe2/CiM3uvZovubTmUj31+XYHscI1t5pbyso4mOVvu3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YN6Ta/2e";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2287606A31D;
	Mon, 14 Dec 2026 16:18:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YN6Ta/2e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E5C91F01564;
	Mon, 14 Dec 2026 16:18:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797265094;
	bh=SYNeiMQvlQqbKlBVjdPekLbI9NIpGY0DgFDgv9rA5/s=;
	h=Date:From:To:Cc:Subject;
	b=YN6Ta/2eaH7W+P2Rf+MUqjXkN7Fy8LhVNb/mKGmUV1zb9NPm+z1IsE6er2mL/rJq+
	 swLx9UKRrAO7vUwfeKbb/Aw17W9rSg1NkKq/7jpInDYZLngyAPXjx0a5UsvT3A7Mlr
	 gxsLpL+Yp3P07FOwH5B3lQM8xDc3eU53D4FGdjGyUmP5ukUNqqc6aC2JjHiwbUTpW5
	 9CF/gqf272lf4Zlh7Z1DLPhZtAd4EUCD0G9wwzTvDTAxrgTdR7VPgV2PATMboJjZyj
	 xeau3o4gswaDTZ3AwHiEseh+IMKuFk1u+A1IAvzltIvr2zonJKXFJVa+WAKmjVssBc
	 1vwR1fEo/4w2g==
Date: Mon, 14 Dec 2026 16:18:10 +0000
From: Mark Brown <broonie@kernel.org>
To: Eric Biggers <ebiggers@kernel.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	Linux Crypto List <linux-crypto@vger.kernel.org>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: manual merge of the libcrypto tree with the crypto tree
Message-ID: <ayAWwmUfsj8Lpw4K@sirena.org.uk>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="eWvr/2DAz2jfN3sE"
Content-Disposition: inline


--eWvr/2DAz2jfN3sE
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the libcrypto tree got a conflict in:

  arch/x86/crypto/Kconfig

between commit:

  352a3d6acecd7 ("crypto: x86/blowfish - Drop the Blowfish assembly code")

=66rom the crypto tree and commit:

  26b08a558ca54 ("crypto: x86/aesni-intel - Remove empty module")

=66rom the libcrypto tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc arch/x86/crypto/Kconfig
index 261444f7be5f5,ab0c6e6638102..0000000000000
--- a/arch/x86/crypto/Kconfig
+++ b/arch/x86/crypto/Kconfig
@@@ -2,31 -2,18 +2,6 @@@
 =20
  menu "Accelerated Cryptographic Algorithms for CPU (x86)"
 =20
- config CRYPTO_AES_NI_INTEL
- 	tristate "Ciphers: AES, modes: GCM (AES-NI/VAES)"
 -config CRYPTO_BLOWFISH_X86_64
 -	tristate "Ciphers: Blowfish, modes: ECB, CBC"
--	depends on 64BIT
- 	select CRYPTO_AEAD
- 	select CRYPTO_LIB_AES
- 	select CRYPTO_LIB_GF128MUL
--	select CRYPTO_SKCIPHER
- 	select CRYPTO_AES
- 	select CRYPTO_CBC
- 	select CRYPTO_XTS
 -	select CRYPTO_BLOWFISH_COMMON
 -	imply CRYPTO_CTR
--	help
- 	  AEAD cipher: AES with GCM
-=20
- 	  Architecture: x86_64 using:
- 	  - AES-NI (AES new instructions)
- 	  - VAES (Vector AES)
-=20
- 	  The module controlled by this option (aesni-intel.ko) no longer
- 	  directly provides the accelerated ECB, CBC, CBC-CTS, CTR, XCTR, and
- 	  XTS code.  Those are now provided by CRYPTO_AES (aes.ko) when the
- 	  corresponding mode option (CRYPTO_XTS, CRYPTO_CBC, etc.) is enabled.
 -	  Block cipher: Blowfish cipher algorithm
 -	  Length-preserving ciphers: Blowfish with ECB and CBC modes
--
- 	  To ensure dm-crypt continues to work in kconfigs with only this option
- 	  set, this option selects CRYPTO_AES, CRYPTO_CBC, and CRYPTO_XTS.
 -	  Architecture: x86_64
--
  config CRYPTO_CAMELLIA_X86_64
  	tristate "Ciphers: Camellia with modes: ECB, CBC"
  	depends on 64BIT

--eWvr/2DAz2jfN3sE
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsgFsEACgkQJNaLcl1U
h9ByvQgAgsd42/EUxzZ4rxL/EmXBq6YZ8At63wHx12EMNx2AiLsxgC35vJI0kGJ1
XmAH8a9uaWVdXb1wQdk6gF/+O573F7xMErl/Sjd4IUTI0oRZhAsu05u3M4CC/d39
lqk0IT3tassRbyJdEzaeSIXWtWh0RGZiIC4Z3YqIREzr2zwX82K+Y4bgiU8YX65u
3+91ynZkdrIZPeG0+W+pFSf33Ob8i/UJEY69ft2TUmc38NeOLFFq/EAn1ZKjeRbq
O5qFHwuk6ZRP8sQPbrXTLnJv/xK21Q9xKzLpCr65DiMCGPgzqJpxGnd4TxPYPPaT
II24A+so82JnCeQ1Owejm7Vc5OvxDw==
=xRJE
-----END PGP SIGNATURE-----

--eWvr/2DAz2jfN3sE--
