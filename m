Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634080;
	b=k8BbKGWLRQhdV6TStr8xThXxbO1UkIZEczjdyKr7P7i3QfmUT9JZY24/AZ02HJ1rqkzZ
	 y/KGf3AOG3B6sSG62AfQee9vidxn8sdEVF+OJTFpff2U7EV5rz5k2gkl2qOA6iNM7oEc1
	 hxoByCbQ+Hyml8cLkahGOb2Lw4inNMkc94tMikchZrn0FYN09zMU8ROa0SAEVuEFfqywu
	 eqCgnDz9H1xVgKEZRdJL7sbh+wSHnztbH0oxlSjfk6Of1dBb9a9YhEBsWNknT414zDtiP
	 VlbSY+wqmZ3/2Km/9QQVba2FamQb6jBATeRmyvPz9vVtFz9dgexdwoc2wSrFjFZ84Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634080;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=PwXjLH31FKUIAtL5Xlcg0qe3IFtMGLqqowAo/a5LFx4=;
	b=vXVmz4Wg4ugxdIj+wo1b4wC0kiJ+Y6McBiC0Fxl5o3YRd2kvfpVE5aiWghd620T488vP
	 G+E5bRnAixTENDuQ6pONqE3/xQ44JjbIR9HSojCHHYWCp+YD6OkE0VnWApzrYMzhLRY7n
	 ZVKYcQ5q35qzr7Cq7o0L5PLzzAxPAL+Rv7rJhj7hux6l5HC64E4GAXZtXx0rRnTHX62rU
	 i267OlJ+Xqpc8DbiuVUO7f6OG0stzyuWDMqfXuvMVjk9DMOGO4C1Zbw/Dtz3vbZ7nslP2
	 nt5Cay9aPezIvIWzRmZeyl6o4u4RP7dCfE1pSe4Lgc+v+PSG0RntlKnGOojEBZRRlkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8Mcp3lN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB76606A31D;
	Mon,  7 Dec 2026 09:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8Mcp3lN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48EA01F00936;
	Mon,  7 Dec 2026 09:01:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796634079;
	bh=PwXjLH31FKUIAtL5Xlcg0qe3IFtMGLqqowAo/a5LFx4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A8Mcp3lN7xvTgUasejiz/UzJ7dm1X2srNDHm82++C9gEd/PNQnUAv4gM1jhuJFDMe
	 5WpXepGLRqYSgypRUrRfPBEDt6GaM3yi2kVNdaX4cFWzveHOtQLy/2Kgg3ioe1CR/s
	 vSyNcnnCdlDm85xi9YdS3kE+VWCj1juWxRwkHGLK1MKqLfPw+UibOr/9Me/j9119zW
	 h9Hetw6bVoZpqBqaQIHeI+HWOBpskZzl7PjcTH2OnF6I8nLh/RP60vXuIiLMKYeHdC
	 LV397Ajw3I8QSYeQTlLRpBnnT6EhjjPkMMPabsrEcdsHFoIiV5ylyOwZz/0qzCW9nO
	 wN+egNY8nrPbw==
Message-ID: <sashiko-outbox-253647@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 3/3] KEYS: asymmetric: integrate SM2 into the
 certificate verification path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gu Bowen" <gubowen5@huawei.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S . Miller" <davem@davemloft.net>, "David Howells" <dhowells@redhat.com>, "Lukas
 Wunner" <lukas@wunner.de>, "Ignat Korchagin" <ignat@linux.win>, linux-crypto@vger.kernel.org, keyrings@vger.kernel.org
Cc: "Stefan Berger" <stefanb@linux.ibm.com>, "Mimi Zohar" <zohar@linux.ibm.com>, "Roberto
 Sassu" <roberto.sassu@huawei.com>, "Dmitry Kasatkin" <dmitry.kasatkin@gmail.com>, "Eric
 Snowberg" <eric.snowberg@oracle.com>, "Tianjia Zhang" <tianjia.zhang@linux.alibaba.com>, "Lu
 Jialin" <lujialin4@huawei.com>
In-Reply-To: <20261207085825.2864756-4-gubowen5@huawei.com>
References: <20261207085825.2864756-1-gubowen5@huawei.com>
 <20261207085825.2864756-4-gubowen5@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:01:18 +0000
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] KEYS: pkcs7_validate_trust_one() converts -ENOPKG to
  -EKEYREJECTED
- [Low] KEYS: pkcs7_get_digest() checks algo_takes_data after
  pkcs7_digest()
- [Low] KEYS: commit message wrongly claims ML-DSA is absent in
  digsig_asymmetric.c
--

commit b7e4b39b22ea152a21218bedefc8d1036b0773d8
Author: Gu Bowen <gubowen5@huawei.com>

KEYS: asymmetric: integrate SM2 into the certificate verification path

This commit wires SM2 as a data-signature algorithm into the X.509,
PKCS#7, and public_key verification paths, maps -ENOENT from
crypto_alloc_sig() to -ENOPKG, and makes pkcs7_get_digest() reject
data-signature algorithms.

> IMA/EVM xattr signatures (digsig_asymmetric) are deliberately not
> wired up: those signatures are made over the file digest, but a
> data-signature algorithm digests whatever it is handed, so the
> semantics need an IMA-side decision first. ML-DSA is not wired up
> there either.

[Severity: Low]
Is the statement about ML-DSA accurate?  asymmetric_verify_v3() in
security/integrity/digsig_asymmetric.c already wires up ML-DSA keys via
asymmetric_verify_v3_hashless().

[ ... ]

> diff --git a/crypto/asymmetric_keys/pkcs7_verify.c b/crypto/asymmetric_ke=
ys/pkcs7_verify.c
> index 474e2c1ae21bb..0126f33a9cbfa 100644
> --- a/crypto/asymmetric_keys/pkcs7_verify.c
> +++ b/crypto/asymmetric_keys/pkcs7_verify.c
> @@ -150,6 +150,16 @@ int pkcs7_get_digest(struct pkcs7_message *pkcs7, co=
nst u8 **buf, u32 *len,
>  	ret =3D pkcs7_digest(pkcs7, sinfo);
>  	if (ret)
>  		return ret;
> +	if (sinfo->sig->algo_takes_data) {
> +		/* Data-signature algorithms sign the raw message (or the
> +		 * authenticated attributes) and digest it internally;
> +		 * there is no intermediate digest to report.  The
> +		 * intermediate buffer would hold the attribute blob,
> +		 * with an attacker-controlled length, so refuse rather
> +		 * than hand it out.
> +		 */
> +		return -EINVAL;
> +	}
>  	if (!sinfo->sig->m_free) {
>  		pr_notice_once("%s: No digest available\n", __func__);
>  		return -EINVAL; /* TODO: MLDSA doesn't necessarily calculate an

[Severity: Low]
Should sinfo->sig->algo_takes_data be checked before calling
pkcs7_digest()?

When an appended SM2 or ML-DSA signature carries authenticated attributes,
pkcs7_digest() allocates the shash and an attribute-sized buffer and hashes
the full payload, only for pkcs7_get_digest() to return -EINVAL.

Placing this check after pkcs7_digest() also leaves the !sinfo->sig->m_free
check below unreachable, since pkcs7_digest() only leaves m_free false when
algo_takes_data is true.  Moving the check before pkcs7_digest() and
dropping the dead !sinfo->sig->m_free branch would avoid both.

[ ... ]

> diff --git a/crypto/asymmetric_keys/public_key.c b/crypto/asymmetric_keys=
/public_key.c
> index d71747d93b2ce..ce18df8ea0dd4 100644
> --- a/crypto/asymmetric_keys/public_key.c
> +++ b/crypto/asymmetric_keys/public_key.c

[ ... ]

> @@ -412,8 +428,15 @@ int public_key_verify_signature(const struct public_=
key *pkey,
>  		return ret;
> =20
>  	tfm =3D crypto_alloc_sig(alg_name, 0, 0);
> -	if (IS_ERR(tfm))
> -		return PTR_ERR(tfm);
> +	if (IS_ERR(tfm)) {
> +		/* Map "algorithm not available" (e.g. module not loadable)
> +		 * to "not supported", so callers treat it as an unsupported
> +		 * signature rather than a hard error -- the same mapping
> +		 * pkcs7_digest() applies to its shash allocation.
> +		 */
> +		ret =3D PTR_ERR(tfm);
> +		return ret =3D=3D -ENOENT ? -ENOPKG : ret;
> +	}
> =20
>  	key =3D kmalloc(pkey->keylen + sizeof(u32) * 2 + pkey->paramlen,
>  		      GFP_KERNEL);

[Severity: Medium]
Does pkcs7_validate_trust_one() defeat this -ENOPKG mapping by turning it
into -EKEYREJECTED?

For a detached cert-less SM2 module signature when the SM2 crypto module is
unavailable and the signing cert is in the trusted keyring,
pkcs7_verify_one() succeeds without allocating a tfm.  Then
pkcs7_validate_trust_one() gets -ENOPKG here but only preserves -ENOMEM:

crypto/asymmetric_keys/pkcs7_trust.c:pkcs7_validate_trust_one() {
    ...
	ret =3D verify_signature(key, sig);
	key_put(key);
	if (ret < 0) {
		if (ret =3D=3D -ENOMEM)
			return ret;
		kleave(" =3D -EKEYREJECTED [verify %d]", ret);
		return -EKEYREJECTED;
	}
    ...
}

As a result, pkcs7_validate_trust() returns -EKEYREJECTED instead of taking
its -ENOPKG path, so module_sig_check() fatally rejects the module even
when sig_enforce is disabled.  Propagating -ENOPKG alongside -ENOMEM in
pkcs7_validate_trust_one() would preserve the intended behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207085825.2864=
756-1-gubowen5@huawei.com?part=3D3
