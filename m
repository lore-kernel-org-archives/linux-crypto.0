Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633964;
	b=NQ7/MZeLZ66d9rYH2hLU5oKw27VN3mEKFSXspC+Wj1xwpgPCN6GtSexjU15ibiD18iPb
	 KkONlhnH1GbLFWuzC9jltFY4H8SzoN4XG7wRa2sYYllqQs1k8b+C+Ilgzur23YB/xrczD
	 w2zp1uCOlweuu0mnEx9WwViJNrJpGqxsSZxgIhE0+Wn+cDUbZWUVSBna9+5P3QXxZXbAX
	 HcKptiBRcmO+UiunX5wcpdXCQWt225YHkrQNVLj4RBbGQZW0nQo7tx7FcUwTe5MocXDJD
	 fnsBEZqQ2OiZzMuDXvEFmeXJyBWKUTc+An5gAyMhOMkhUwzBeKb7ijU6tY1dVp96F6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633964;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=liNr6cl2WmIqBe0b0Q2SYLrYt2EtoE2xUBnmNQCvurQ=;
	b=lfq9xMI8lujmwEKDrgoHOZkmGWryz91FzukEtVYns3nArkh12cUpLcMyqLOIDNZGbFNL
	 hDFTPCPBjKCaAk4x0REQInBM81hSAeCOZHEO9cUnTyNn0pOWCNI+kHXEhMv41TKHqkYCN
	 pF/qKVKYEo6/U5aqG6IJ6T6FEj6rIkzuTeJwSHZFii+8JIe1xWI9syrfw5NbDO+aUhSeO
	 9OEeMFf8zEgXdn/ycgH48t2zqTOTqNqTbsNgdvcju87cRKsA+OVUpXzoj1WtUG7BiMPKY
	 l8VUt4QPZRz36xKR3RqHwqYcdfD/n1saRr2u1E14uURPzfDG5rZhZ7ABdP6dTFnP2Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fdCowQVs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37AE6606A33A;
	Mon,  7 Dec 2026 08:59:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fdCowQVs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70F8D1F00A11;
	Mon,  7 Dec 2026 08:59:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796633964;
	bh=liNr6cl2WmIqBe0b0Q2SYLrYt2EtoE2xUBnmNQCvurQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fdCowQVsju19GtXcf5wuxMG0dTVS45e/YVgzYNwUVTkhVDNtq/Jq5QYny/rrTXN3B
	 t2FgXNAabjtlcjmnlQ4zxAJgqijEdlpWTRNeEx6E6+104g5f4l6J4q028qbZ1R3MD8
	 8DdoYm93Eu77Zfam9beqhXWFUZiVRh99Yk17dUbaDigsC5CEwndBb6P6yz5Nfvo1gE
	 gpP6bI4/+ByURSlD6ob/vTKKarWErjJeYyCyTvOcvQA0Ufkf6IaRrLvju6FJRxFumK
	 a+uCf7MpdsswFACLnMKmZE6MSQ68OCnIZ6ezCzcoTI4/JI37Z93wv2Z7Fw3MDkjMBd
	 2YcEnTPlwDsmQ==
Message-ID: <sashiko-outbox-253641@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 2/3] crypto: sm2 - resurrect on top of the
 crypto_sig API
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gu Bowen" <gubowen5@huawei.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S . Miller" <davem@davemloft.net>, "David Howells" <dhowells@redhat.com>, "Lukas
 Wunner" <lukas@wunner.de>, "Ignat Korchagin" <ignat@linux.win>, linux-crypto@vger.kernel.org, keyrings@vger.kernel.org
Cc: "Stefan Berger" <stefanb@linux.ibm.com>, "Mimi Zohar" <zohar@linux.ibm.com>, "Roberto
 Sassu" <roberto.sassu@huawei.com>, "Dmitry Kasatkin" <dmitry.kasatkin@gmail.com>, "Eric
 Snowberg" <eric.snowberg@oracle.com>, "Tianjia Zhang" <tianjia.zhang@linux.alibaba.com>, "Lu
 Jialin" <lujialin4@huawei.com>
In-Reply-To: <20261207085825.2864756-3-gubowen5@huawei.com>
References: <20261207085825.2864756-1-gubowen5@huawei.com>
 <20261207085825.2864756-3-gubowen5@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:59:23 +0000
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] crypto: sm2_get_signature_rs() accepts negative ASN.1 INTEGER
  encodings
- [Low] crypto: sm2_parse_pub_key() accepts truncated 51-63 byte public
  keys
- [Low] crypto: redundant zero-padding and dead code in
  sm2_z_digest_update_vli()
- [Low] crypto: sm2_init() uses subsys_initcall() instead of
  module_init()
--

commit a4e1a9987367e8f43755fb3aa791ea3b4b626661
Author: Gu Bowen <gubowen5@huawei.com>

crypto: sm2 - resurrect on top of the crypto_sig API

This commit re-introduces the SM2 public key algorithm on top of the
crypto_sig API using the kernel's ECC and SM3 libraries, along with DER
signature decoding and testmgr self-tests.

> diff --git a/crypto/sm2.c b/crypto/sm2.c
> new file mode 100644
> index 0000000000000..56a1d10741389
> --- /dev/null
> +++ b/crypto/sm2.c

[ ... ]

> +static int sm2_get_signature_rs(u64 *dest, size_t hdrlen, unsigned char =
tag,
> +				const void *value, size_t vlen,
> +				unsigned int ndigits)
> +{
> +	size_t bufsize =3D ndigits * sizeof(u64);
> +	const char *d =3D value;
> +
> +	if (!value || !vlen || vlen > bufsize + 1)
> +		return -EINVAL;
> +
> +	/*
> +	 * vlen may be 1 byte larger than bufsize due to a leading zero byte
> +	 * (necessary if the most significant bit of the integer is set).
> +	 */
> +	if (vlen > bufsize) {
> +		/* skip over leading zeros that make 'value' a positive int */
> +		if (*d =3D=3D 0) {
> +			vlen -=3D 1;
> +			d++;
> +		} else {
> +			return -EINVAL;
> +		}
> +	}
> +
> +	ecc_digits_from_bytes(d, vlen, dest, ndigits);
> +
> +	return 0;
> +}

[Severity: Medium]
Does sm2_get_signature_rs() accept negative ASN.1 INTEGER encodings?

asn1_ber_decoder() passes the raw INTEGER content octets directly to the
callback without checking sign bits or minimality.  Because *d is only
checked when vlen > bufsize, stripping the mandatory leading 0x00 byte from
a valid 33-byte r or s component (leaving 32 bytes with bit 7 set in d[0])
produces a negative ASN.1 INTEGER that ecc_digits_from_bytes() decodes as a
positive integer and _sm2_verify() accepts, allowing trivial signature
malleability.  Non-minimal leading zero bytes (vlen > 1 && d[0] =3D=3D 0 &&
!(d[1] & 0x80)) also pass unrejected.

Treating d as const u8 * and rejecting d[0] & 0x80 as well as non-minimal
leading zero bytes before stripping a single valid leading zero byte would
enforce valid positive DER integers.

[ ... ]

> +static int sm2_parse_pub_key(u64 *x, u64 *y, const void *key,
> +			     unsigned int keylen, unsigned int ndigits)
> +{
> +	const unsigned char *d =3D key;
> +	unsigned int digitlen;
> +
> +	if (keylen < 1 || ((keylen - 1) & 1) !=3D 0)
> +		return -EINVAL;
> +
> +	/* we only accept uncompressed format indicated by '4' */
> +	if (d[0] !=3D 4)
> +		return -EINVAL;
> +
> +	digitlen =3D (keylen - 1) >> 1;
> +	if (DIV_ROUND_UP(digitlen, sizeof(u64)) !=3D ndigits)
> +		return -EINVAL;

[Severity: Low]
Can sm2_parse_pub_key() accept truncated 51 to 63 byte public keys?

For ndigits =3D=3D 4, DIV_ROUND_UP(digitlen, sizeof(u64)) =3D=3D 4 holds fo=
r every
digitlen from 25 through 32, so non-canonical truncated keys are accepted
whenever both coordinates have leading zero bytes.  Since SM2 P-256 always
uses fixed 32-byte coordinates, checking digitlen !=3D ndigits * sizeof(u64)
is simpler and enforces the 65-byte uncompressed format.

[ ... ]

> +static void sm2_z_digest_update_vli(struct sm3_ctx *sctx,
> +				    const u64 *vli, unsigned int ndigits,
> +				    unsigned int pbytes)
> +{
> +	static const unsigned char zero[ECC_MAX_BYTES];
> +	u8 be[ECC_MAX_BYTES];
> +	unsigned int nbytes =3D ndigits * sizeof(u64);
> +	unsigned int off, len;
> +
> +	sm2_digits_to_be(be, vli, ndigits);
> +
> +	/* skip leading zero bytes to get the minimal representation */
> +	for (off =3D 0; off < nbytes && !be[off]; off++)
> +		;
> +	len =3D nbytes - off;
> +
> +	if (len < pbytes) {
> +		/* padding with zero */
> +		sm3_update(sctx, zero, pbytes - len);
> +	} else if (len > pbytes) {
> +		/* take the least-significant pbytes bytes */
> +		off =3D nbytes - pbytes;
> +		len =3D pbytes;
> +	}
> +
> +	sm3_update(sctx, be + off, len);
> +}

[Severity: Low]
Is the zero-padding loop in sm2_z_digest_update_vli() redundant?

Every call comes from sm2_z_digest() with pbytes =3D=3D ndigits * sizeof(u6=
4),
which is identical to nbytes, and sm2_digits_to_be() already produces the
zero-padded big-endian bytes in be[].  Skipping leading zeros only to feed
them back from zero[] hashes the same byte sequence as a single
sm3_update(sctx, be, nbytes), the len > pbytes branch is dead code, and the
72-byte zero[] and be[] arrays can be replaced with a single 32-byte stack
buffer.

[ ... ]

> +subsys_initcall(sm2_init);
> +module_exit(sm2_exit);

[Severity: Low]
Should sm2_init() use module_init() instead of subsys_initcall()?

Commit ef93f1562803 ("Revert "crypto: run initcalls for generic
implementations earlier"") moved all Crypto API algorithm registrations in
crypto/ (including ecdsa.c, ecrdsa.c, and mldsa.c) and crypto/algboss.c
back to module_init(), reserving subsys_initcall() for lib/crypto/ arch
initializers such as sm3_mod_init().  Because crypto/ is linked before
lib/, a built-in subsys_initcall(sm2_init) runs before both sm3_mod_init()
and cryptomgr_init().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207085825.2864=
756-1-gubowen5@huawei.com?part=3D2
